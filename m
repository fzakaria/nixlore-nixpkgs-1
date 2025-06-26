From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python313Packages.aioshelly: 13.6.0 -> 13.7.0
Date: Thu, 26 Jun 2025 08:19:18 +0000
Message-ID: <420153.c3007618357@nixpkgs.nixlore.dev>
In-Reply-To: <420153@nixpkgs.nixlore.dev>
References: <420153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420153#issuecomment-3007618357
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 420153`
Commit: `56f5db400a08617de154dadb41d967c5fdc942a7`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- home-assistant-component-tests.switchbot

  :white_check_mark: 52 packages built:

- home-assistant-component-tests.acaia
- home-assistant-component-tests.airthings_ble
- home-assistant-component-tests.aranet
- home-assistant-component-tests.bluemaestro
- home-assistant-component-tests.bluetooth_adapters
- home-assistant-component-tests.bluetooth_le_tracker
- home-assistant-component-tests.bthome
- home-assistant-component-tests.dormakaba_dkey
- home-assistant-component-tests.eq3btsmart
- home-assistant-component-tests.eufylife_ble
- home-assistant-component-tests.fjaraskupan
- home-assistant-component-tests.gardena_bluetooth
- home-assistant-component-tests.govee_ble
- home-assistant-component-tests.homekit_controller
- home-assistant-component-tests.husqvarna_automower_ble
- home-assistant-component-tests.ibeacon
- home-assistant-component-tests.idasen_desk
- home-assistant-component-tests.improv_ble
- home-assistant-component-tests.inkbird
- home-assistant-component-tests.iron_os
- home-assistant-component-tests.kegtron
- home-assistant-component-tests.keymitt_ble
- home-assistant-component-tests.kulersky
- home-assistant-component-tests.lamarzocco
- home-assistant-component-tests.ld2410_ble
- home-assistant-component-tests.leaone
- home-assistant-component-tests.led_ble
- home-assistant-component-tests.melnor
- home-assistant-component-tests.moat
- home-assistant-component-tests.mopeka
- home-assistant-component-tests.motionblinds_ble
- home-assistant-component-tests.oralb
- home-assistant-component-tests.private_ble_device
- home-assistant-component-tests.probe_plus
- home-assistant-component-tests.qingping
- home-assistant-component-tests.rapt_ble
- home-assistant-component-tests.ruuvitag_ble
- home-assistant-component-tests.sensirion_ble
- home-assistant-component-tests.sensorpro
- home-assistant-component-tests.sensorpush
- home-assistant-component-tests.shelly
- home-assistant-component-tests.snooz
- home-assistant-component-tests.thermobeacon
- home-assistant-component-tests.thermopro
- home-assistant-component-tests.tilt_ble
- home-assistant-component-tests.xiaomi_ble
- home-assistant-component-tests.yalexs_ble
- home-assistant-component-tests.zeroconf
- python312Packages.aioshelly
- python312Packages.aioshelly.dist
- python313Packages.aioshelly
- python313Packages.aioshelly.dist

---

Error logs: `x86_64-linux`

home-assistant-component-tests.switchbot
<pre>2025-06-26 08:18:26.990 INFO     SyncWorker_0 homeassistant.loader:loader.py:774 Loaded bluetooth_adapters from homeassistant.components.bluetooth_adapters
2025-06-26 08:18:26.991 INFO     MainThread homeassistant.setup:setup.py:394 Setting up bluetooth_adapters
2025-06-26 08:18:26.992 INFO     MainThread homeassistant.setup:setup.py:394 Setting up switchbot
2025-06-26 08:18:26.994 INFO     MainThread homeassistant.components.switchbot.coordinator:coordinator.py:118 Device test-name is online
2025-06-26 08:18:26.996 INFO     SyncWorker_0 homeassistant.loader:loader.py:774 Loaded switch from homeassistant.components.switch
2025-06-26 08:18:26.996 INFO     SyncWorker_0 homeassistant.loader:loader.py:774 Loaded sensor from homeassistant.components.sensor
2025-06-26 08:18:26.997 INFO     MainThread homeassistant.setup:setup.py:394 Setting up switch
2025-06-26 08:18:26.997 INFO     MainThread homeassistant.components.switch:entity_platform.py:367 Setting up switchbot.switch
2025-06-26 08:18:26.998 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:967 Registered new switch.switchbot entity: switch.test_name
2025-06-26 08:18:26.998 INFO     MainThread homeassistant.setup:setup.py:394 Setting up sensor
2025-06-26 08:18:26.999 INFO     MainThread homeassistant.components.sensor:entity_platform.py:367 Setting up switchbot.sensor
2025-06-26 08:18:26.999 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:967 Registered new sensor.switchbot entity: sensor.test_name_voltage
2025-06-26 08:18:27.000 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:967 Registered new sensor.switchbot entity: sensor.test_name_current
2025-06-26 08:18:27.000 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:967 Registered new sensor.switchbot entity: sensor.test_name_power
2025-06-26 08:18:27.000 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:967 Registered new sensor.switchbot entity: sensor.test_name_bluetooth_signal
--------------------------- snapshot report summary ----------------------------
1 snapshot passed.
=========================== short test summary info ============================
FAILED tests/components/switchbot/test_sensor.py::test_relay_switch_1pm_power_sensor - AssertionError: assert '0' == '4.9'
======================== 1 failed, 137 passed in 7.60s =========================</pre>
