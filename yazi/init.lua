-- ~/.config/yazi/init.lua
function Linemode:size_and_btime()
  local time = math.floor(self._file.cha.btime or 0)
  if time == 0 then
    time = ""
  elseif os.date("%Y", time) == os.date("%Y") then
    time = os.date("%b %d %H:%M", time)
  else
    time = os.date("%b %d %Y", time)
  end

  local size = self._file:size()
  return string.format("%s  %s", size and ya.readable_size(size) or "-", time)
end

local M = {}

function M:spot(job)
  -- Fetch file metadata
  local file = job.file
  local size = file:size()
  local size_str = size and ya.readable_size(size) or "0 B"

  -- Format date modified
  local mtime = math.floor(file.cha.mtime or 0)
  local time_str = mtime > 0 and os.date("%Y-%m-%d %H:%M:%S", mtime) or "Unknown"

  -- Render the information inside the Spotter UI
  job.area:layout(ui.Layout.Vertical {
    ui.Constraint.Length(1),
    ui.Constraint.Length(1),
    ui.Constraint.Length(1),
    ui.Constraint.Fill(1),
  })

  ui.Render(ui.List {
    ui.ListItem(string.format(" Name: %s", file.url:name())),
    ui.ListItem(string.format(" Size: %s", size_str)),
    ui.ListItem(string.format(" Modified: %s", time_str)),
  }:area(job.area))
end

return M
