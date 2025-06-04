From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python313Packages.bleak-esphome: 2.15.1 -> 2.16.0
Date: Wed, 04 Jun 2025 07:03:46 +0000
Message-ID: <413811.c2938858037@nixpkgs.nixlore.dev>
In-Reply-To: <413811@nixpkgs.nixlore.dev>
References: <413811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413811#issuecomment-2938858037
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 413811`
Commit: `cd6c4b470fec50f233d0d8182d5d9453d0d12e3d`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- home-assistant-component-tests.esphome

  :white_check_mark: 50 packages built:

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
- home-assistant-component-tests.qingping
- home-assistant-component-tests.rapt_ble
- home-assistant-component-tests.ruuvitag_ble
- home-assistant-component-tests.sensirion_ble
- home-assistant-component-tests.sensorpro
- home-assistant-component-tests.sensorpush
- home-assistant-component-tests.snooz
- home-assistant-component-tests.switchbot
- home-assistant-component-tests.thermobeacon
- home-assistant-component-tests.thermopro
- home-assistant-component-tests.tilt_ble
- home-assistant-component-tests.xiaomi_ble
- home-assistant-component-tests.yalexs_ble
- python312Packages.bleak-esphome
- python312Packages.bleak-esphome.dist
- python313Packages.bleak-esphome
- python313Packages.bleak-esphome.dist

---

Error logs: `x86_64-linux`

home-assistant-component-tests.esphome
<pre>2025-06-04 06:40:44.806 INFO     MainThread homeassistant.setup:setup.py:394 Setting up ffmpeg
2025-06-04 06:40:44.810 INFO     MainThread homeassistant.setup:setup.py:394 Setting up wake_word
2025-06-04 06:40:44.814 INFO     MainThread asyncio:base_events.py:1792 execute program '/nix/store/7v6a47qh8p84bgds916jlmm6ayvd1n4m-ffmpeg-headless-7.1.1-bin/bin/ffmpeg': <_UnixSubprocessTransport pid=915 running stdin=<_UnixWritePipeTransport fd=23 idle bufsize=0> stdout=<_UnixReadPipeTransport fd=24 polling>>
2025-06-04 06:40:44.840 INFO     MainThread asyncio:unix_events.py:570 <_UnixReadPipeTransport fd=24 polling> was closed by peer
2025-06-04 06:40:44.840 INFO     MainThread asyncio:base_subprocess.py:229 <_UnixSubprocessTransport pid=915 running stdin=<_UnixWritePipeTransport closed fd=23 closed> stdout=<_UnixReadPipeTransport closed fd=24 closed>> exited with return code 0
2025-06-04 06:40:44.841 INFO     MainThread homeassistant.setup:setup.py:394 Setting up tts
2025-06-04 06:40:44.844 INFO     MainThread homeassistant.setup:setup.py:394 Setting up assist_pipeline
2025-06-04 06:40:44.846 INFO     MainThread homeassistant.setup:setup.py:394 Setting up esphome
2025-06-04 06:40:44.850 INFO     MainThread aioesphomeapi.reconnect_logic:reconnect_logic.py:199 Successfully connected to <Mock name='mock.log_name' id='140735185194352'> in 0.000s
2025-06-04 06:40:44.851 INFO     MainThread aioesphomeapi.reconnect_logic:reconnect_logic.py:212 Successful handshake with <Mock name='mock.log_name' id='140735185194352'> in 0.000s
2025-06-04 06:40:44.853 INFO     SyncWorker_0 homeassistant.loader:loader.py:774 Loaded light from homeassistant.components.light
2025-06-04 06:40:44.854 INFO     MainThread homeassistant.setup:setup.py:394 Setting up light
2025-06-04 06:40:44.864 INFO     MainThread homeassistant.components.light:entity_platform.py:367 Setting up esphome.light
2025-06-04 06:40:49.392 WARNING  MainThread asyncio:base_events.py:2029 Executing <Task finished name='config entry forward setup Mock Title esphome 01JWWTQE7T798DHWPPX9Y2C72N light' coro=<ConfigEntries._async_forward_entry_setup() done, defined at /build/source/homeassistant/config_entries.py:2646> result=True created at /build/source/homeassistant/util/async_.py:45> took 4.538 seconds
2025-06-04 06:40:49.394 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:951 Registered new light.esphome entity: light.test_mylight
--------------------------- snapshot report summary ----------------------------
3 snapshots passed.
=========================== short test summary info ============================
FAILED tests/components/esphome/test_light.py::test_light_no_color_modes - TimeoutError
=================== 1 failed, 268 passed in 78.95s (0:01:18) ===================</pre>
