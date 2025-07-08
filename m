From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python313Packages.pyswitchbot: 0.67.0 -> 0.68.1
Date: Tue, 08 Jul 2025 18:31:55 +0000
Message-ID: <423417.c3049927597@nixpkgs.nixlore.dev>
In-Reply-To: <423417@nixpkgs.nixlore.dev>
References: <423417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423417#issuecomment-3049927597
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 423417`
Commit: `aeb6472b963a6a2dc20bd18b608749c6d6587aba`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- home-assistant-component-tests.shelly

  :white_check_mark: 6 packages built:

- home-assistant-component-tests.mopeka
- home-assistant-component-tests.switchbot
- python312Packages.pyswitchbot
- python312Packages.pyswitchbot.dist
- python313Packages.pyswitchbot
- python313Packages.pyswitchbot.dist

---

Error logs: `x86_64-linux`

home-assistant-component-tests.shelly
<pre>2025-07-08 16:20:36.384 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:1032 Registered new sensor.shelly entity: sensor.test_name_input_1_analog
2025-07-08 16:20:36.384 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:1032 Registered new sensor.shelly entity: sensor.test_name_input_1_analog_value
2025-07-08 16:20:36.384 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:1032 Registered new sensor.shelly entity: sensor.test_name_gas_pulse_counter
2025-07-08 16:20:36.384 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:1032 Registered new sensor.shelly entity: sensor.test_name_gas_counter_value
2025-07-08 16:20:36.384 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:1032 Registered new sensor.shelly entity: sensor.test_name_gas_pulse_counter_frequency
2025-07-08 16:20:36.384 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:1032 Registered new sensor.shelly entity: sensor.test_name_gas_pulse_counter_frequency_value
2025-07-08 16:20:36.385 DEBUG    MainThread homeassistant.loader:loader.py:988 Component update import took 0.000 seconds (loaded_executor=False)
2025-07-08 16:20:36.385 INFO     MainThread homeassistant.setup:setup.py:393 Setting up update
2025-07-08 16:20:36.385 INFO     MainThread homeassistant.components.update:entity_platform.py:367 Setting up shelly.update
2025-07-08 16:20:36.385 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:1032 Registered new update.shelly entity: update.test_name_firmware
2025-07-08 16:20:36.385 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:1032 Registered new update.shelly entity: update.test_name_beta_firmware
2025-07-08 16:20:36.385 DEBUG    MainThread homeassistant.components.update:entity_platform.py:949 Not adding entity Beta firmware because it's disabled
2025-07-08 16:20:36.386 WARNING  MainThread homeassistant.helpers.frame:frame.py:335 Detected that integration 'shelly' calls async_forward_entry_setups for integration shelly with title: Test name and entry_id: 01JZNDDMCR7M5GSGE0S6T42XMG, during setup without awaiting async_forward_entry_setups, which can cause the setup lock to be released before the setup is done at homeassistant/components/shelly/coordinator.py, line 240: await self.hass.config_entries.async_forward_entry_setups(. This will stop working in Home Assistant 2025.1, please create a bug report at https://github.com/home-assistant/core/issues?q=is%3Aopen+is%3Aissue+label%3A%22integration%3A+shelly%22
2025-07-08 16:20:37.374 DEBUG    MainThread tests.common:common.py:1535 Writing data to auth: {'version': 1, 'minor_version': 1, 'key': 'auth', 'data_func': <bound method AuthStore._data_to_save of <homeassistant.auth.auth_store.AuthStore object at 0x7fffab911a50>>}
2025-07-08 16:20:39.526 DEBUG    MainThread homeassistant.loader:loader.py:1176 Importing platforms for homeassistant executor=['trigger'] loop=[] took 3.15s
--------------------------- snapshot report summary ----------------------------
218 snapshots passed.
=========================== short test summary info ============================
FAILED tests/components/shelly/test_sensor.py::test_rpc_sleeping_update_entity_service - AssertionError: assert <state sensor.test_name_temperature=22.9; state_clas...
======================== 1 failed, 444 passed in 23.73s ========================</pre>
