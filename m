From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.xiaomi-ble: 1.25.0 -> 1.26.0
Date: Sat, 12 Dec 2026 12:36:03 +0000
Message-ID: <601244.c7651684609@nixpkgs.nixlore.dev>
In-Reply-To: <601244@nixpkgs.nixlore.dev>
References: <601244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601244#issuecomment-7651684609
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 601244`
Commit: `225207ac5fda4c710318f80724e1d262fcbcff7d`

---
### `x86_64-linux`

  ❌ 1 package failed to build:

- tests.home-assistant-components.xiaomi_ble

  ✅ 2 packages built:

- python314Packages.xiaomi-ble
- python313Packages.xiaomi-ble

---

tests.home-assistant-components.xiaomi_ble
<pre>2026-12-12 12:35:54.723 INFO     SyncWorker_0 homeassistant.loader:loader.py:918 Loaded bluetooth_adapters from homeassistant.components.bluetooth_adapters
2026-12-12 12:35:54.724 INFO     MainThread homeassistant.setup:setup.py:530 Setting up bluetooth_adapters
2026-12-12 12:35:54.725 INFO     MainThread homeassistant.setup:setup.py:530 Setting up xiaomi_ble
2026-12-12 12:35:54.727 INFO     SyncWorker_0 homeassistant.loader:loader.py:918 Loaded binary_sensor from homeassistant.components.binary_sensor
2026-12-12 12:35:54.728 INFO     SyncWorker_0 homeassistant.loader:loader.py:918 Loaded event from homeassistant.components.event
2026-12-12 12:35:54.728 INFO     MainThread homeassistant.setup:setup.py:530 Setting up event
2026-12-12 12:35:54.730 INFO     MainThread homeassistant.components.event:entity_platform.py:484 Setting up xiaomi_ble.event
2026-12-12 12:35:54.732 INFO     SyncWorker_0 homeassistant.loader:loader.py:918 Loaded sensor from homeassistant.components.sensor
2026-12-12 12:35:54.733 INFO     MainThread homeassistant.setup:setup.py:530 Setting up binary_sensor
2026-12-12 12:35:54.733 INFO     MainThread homeassistant.components.binary_sensor:entity_platform.py:484 Setting up xiaomi_ble.binary_sensor
2026-12-12 12:35:54.734 INFO     MainThread homeassistant.setup:setup.py:530 Setting up sensor
2026-12-12 12:35:54.734 INFO     MainThread homeassistant.components.sensor:entity_platform.py:484 Setting up xiaomi_ble.sensor
2026-12-12 12:35:54.735 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:1812 Registered new sensor.xiaomi_ble entity: sensor.baby_thermometer_6fc1_temperature
2026-12-12 12:35:54.736 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:1812 Registered new sensor.xiaomi_ble entity: sensor.baby_thermometer_6fc1_battery
2026-12-12 12:35:54.736 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:1812 Registered new sensor.xiaomi_ble entity: sensor.baby_thermometer_6fc1_signal_strength
--------------------------- snapshot report summary ----------------------------
1 snapshot passed.
=========================== short test summary info ============================
FAILED tests/components/xiaomi_ble/test_sensor.py::test_sensors - AssertionError: assert &#x27;36.431621704&#x27; == &#x27;36.8719980616822&#x27;
========================= 1 failed, 99 passed in 5.80s =========================</pre>
