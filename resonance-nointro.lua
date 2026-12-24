local url = "https://raw.githubusercontent.com/namaeless/robloxresonance/refs/heads/main/resonance_nointro.lua"
local req = request or http_request or (syn and syn.request) or (http and http.request)
local src

if req then
    local ok, res = pcall(req, {
        Url = url,
        Method = "GET",
        Headers = { ["Accept-Encoding"] = "identity" },
    })
    if ok and type(res) == "table" and res.StatusCode == 200 then
        src = res.Body
    end
end

if not src or src:sub(1, 2) ~= "--" then
    src = game:HttpGet(url)
end

if src:sub(1, 2) ~= "--" then
    warn("Bad download. Size:", #src, "First bytes:", src:byte(1, 6))
    return
end

local run, err = loadstring(src, "@ResonanceLoader")
if not run then
    warn("Compile error:", err)
    return
end
run()
