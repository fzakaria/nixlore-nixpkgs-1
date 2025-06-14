From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python313Packages.pyswitchbot: 0.65.0 -> 0.66.0
Date: Sat, 14 Jun 2025 06:56:33 +0000
Message-ID: <416604.c2972370042@nixpkgs.nixlore.dev>
In-Reply-To: <416604@nixpkgs.nixlore.dev>
References: <416604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416604#issuecomment-2972370042
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 416604`
Commit: `b3ed810a95ab4ea2302ae201f27ffe3dcc5fdd19`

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
<pre>2025-06-14 06:49:58.781 INFO     SyncWorker_0 homeassistant.loader:loader.py:774 Loaded bluetooth_adapters from homeassistant.components.bluetooth_adapters
2025-06-14 06:49:58.782 INFO     MainThread homeassistant.setup:setup.py:394 Setting up bluetooth_adapters
2025-06-14 06:49:58.782 INFO     MainThread homeassistant.setup:setup.py:394 Setting up switchbot
2025-06-14 06:49:58.783 INFO     MainThread homeassistant.components.switchbot.coordinator:coordinator.py:118 Device test-name is online
2025-06-14 06:49:58.784 INFO     SyncWorker_0 homeassistant.loader:loader.py:774 Loaded switch from homeassistant.components.switch
2025-06-14 06:49:58.785 INFO     SyncWorker_0 homeassistant.loader:loader.py:774 Loaded sensor from homeassistant.components.sensor
2025-06-14 06:49:58.786 INFO     MainThread homeassistant.setup:setup.py:394 Setting up switch
2025-06-14 06:49:58.786 INFO     MainThread homeassistant.components.switch:entity_platform.py:367 Setting up switchbot.switch
2025-06-14 06:49:58.786 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:967 Registered new switch.switchbot entity: switch.test_name
2025-06-14 06:49:58.787 INFO     MainThread homeassistant.setup:setup.py:394 Setting up sensor
2025-06-14 06:49:58.787 INFO     MainThread homeassistant.components.sensor:entity_platform.py:367 Setting up switchbot.sensor
2025-06-14 06:49:58.787 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:967 Registered new sensor.switchbot entity: sensor.test_name_voltage
2025-06-14 06:49:58.788 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:967 Registered new sensor.switchbot entity: sensor.test_name_current
2025-06-14 06:49:58.788 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:967 Registered new sensor.switchbot entity: sensor.test_name_power
2025-06-14 06:49:58.788 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:967 Registered new sensor.switchbot entity: sensor.test_name_bluetooth_signal
--------------------------- snapshot report summary ----------------------------
1 snapshot passed.
=========================== short test summary info ============================
FAILED tests/components/switchbot/test_sensor.py::test_relay_switch_1pm_power_sensor - AssertionError: assert '0' == '4.9'
======================== 1 failed, 137 passed in 4.89s =========================</pre>
