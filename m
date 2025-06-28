From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] python3Packages.pyswitchbot: 0.65.0 -> 0.67.0
Date: Sat, 28 Jun 2025 17:44:55 +0000
Message-ID: <416117.c3015905118@nixpkgs.nixlore.dev>
In-Reply-To: <416117@nixpkgs.nixlore.dev>
References: <416117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416117#issuecomment-3015905118
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 416117`
Commit: `e8fc143502d966a68d5894f0f3abe5f416aee8e1`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- home-assistant-component-tests.switchbot

  :white_check_mark: 6 packages built:

- home-assistant-component-tests.mopeka
- home-assistant-component-tests.shelly
- python312Packages.pyswitchbot
- python312Packages.pyswitchbot.dist
- python313Packages.pyswitchbot
- python313Packages.pyswitchbot.dist

---

Error logs: `x86_64-linux`

home-assistant-component-tests.switchbot
<pre>2025-06-28 17:44:22.055 INFO     SyncWorker_1 homeassistant.loader:loader.py:774 Loaded bluetooth_adapters from homeassistant.components.bluetooth_adapters
2025-06-28 17:44:22.057 INFO     MainThread homeassistant.setup:setup.py:394 Setting up bluetooth_adapters
2025-06-28 17:44:22.058 INFO     MainThread homeassistant.setup:setup.py:394 Setting up switchbot
2025-06-28 17:44:22.059 INFO     MainThread homeassistant.components.switchbot.coordinator:coordinator.py:118 Device test-name is online
2025-06-28 17:44:22.062 INFO     SyncWorker_0 homeassistant.loader:loader.py:774 Loaded switch from homeassistant.components.switch
2025-06-28 17:44:22.064 INFO     MainThread homeassistant.setup:setup.py:394 Setting up switch
2025-06-28 17:44:22.064 INFO     MainThread homeassistant.components.switch:entity_platform.py:367 Setting up switchbot.switch
2025-06-28 17:44:22.065 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:967 Registered new switch.switchbot entity: switch.test_name
2025-06-28 17:44:22.066 INFO     SyncWorker_1 homeassistant.loader:loader.py:774 Loaded sensor from homeassistant.components.sensor
2025-06-28 17:44:22.067 INFO     MainThread homeassistant.setup:setup.py:394 Setting up sensor
2025-06-28 17:44:22.067 INFO     MainThread homeassistant.components.sensor:entity_platform.py:367 Setting up switchbot.sensor
2025-06-28 17:44:22.068 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:967 Registered new sensor.switchbot entity: sensor.test_name_voltage
2025-06-28 17:44:22.069 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:967 Registered new sensor.switchbot entity: sensor.test_name_current
2025-06-28 17:44:22.070 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:967 Registered new sensor.switchbot entity: sensor.test_name_power
2025-06-28 17:44:22.070 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:967 Registered new sensor.switchbot entity: sensor.test_name_bluetooth_signal
--------------------------- snapshot report summary ----------------------------
1 snapshot passed.
=========================== short test summary info ============================
FAILED tests/components/switchbot/test_sensor.py::test_relay_switch_1pm_power_sensor - AssertionError: assert '0' == '4.9'
======================== 1 failed, 137 passed in 9.89s =========================</pre>
