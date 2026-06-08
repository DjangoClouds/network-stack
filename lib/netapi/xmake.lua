debugOption("NetAPI")

rule("network_stack.checks")
  after_load(function (target)
    local networkDevice = "data.board.devices.spi_ethmac"
    if has_config("network-device") then
      networkDevice = get_config("network-device")
    else
      print("No network device specified, using default: data.board.devices.spi_ethmac")
    end
    local audit = {   -- A query with a rego file
      query='data.network_stack.valid(' .. networkDevice .. ')',
      module="../../network_stack.rego"
    }
    target:set("cheriot.audit", {audit})
  end)

compartment("NetAPI")
  add_rules("network_stack.checks", {private = false})
  add_rules("cheriot.component-debug")
  set_default(false)
  add_includedirs("../../include")
  add_deps("freestanding", "TCPIP")
  add_files("NetAPI.cc")
  add_defines("CHERIOT_NO_AMBIENT_MALLOC")
  add_rules("cheriot.network-stack.ipv6")

