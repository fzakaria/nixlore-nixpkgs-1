From: "JamieMagee" <JamieMagee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python313Packages.psnawp: init at 3.0.0
Date: Tue, 08 Jul 2025 02:37:41 +0000
Message-ID: <423362.c3047163495@nixpkgs.nixlore.dev>
In-Reply-To: <423362@nixpkgs.nixlore.dev>
References: <423362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423362#issuecomment-3047163495
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 423362`
Commit: `a99f8a2bc983df9a857bc1c77eff18511207b636`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- home-assistant-component-tests.playstation_network

  :white_check_mark: 4 packages built:

- python312Packages.psnawp
- python312Packages.psnawp.dist
- python313Packages.psnawp
- python313Packages.psnawp.dist

---

Error logs: `x86_64-linux`

home-assistant-component-tests.playstation_network
<pre>------------------------------ Captured log call -------------------------------
2025-07-08 02:37:41.987 INFO     SyncWorker_0 homeassistant.loader:loader.py:774 Loaded playstation_network from homeassistant.components.playstation_network
2025-07-08 02:37:41.987 INFO     MainThread homeassistant.setup:setup.py:393 Setting up playstation_network
2025-07-08 02:37:41.988 INFO     SyncWorker_0 homeassistant.loader:loader.py:774 Loaded sensor from homeassistant.components.sensor
2025-07-08 02:37:41.988 INFO     MainThread homeassistant.setup:setup.py:393 Setting up sensor
2025-07-08 02:37:41.989 INFO     MainThread homeassistant.components.sensor:entity_platform.py:367 Setting up playstation_network.sensor
2025-07-08 02:37:41.989 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:1032 Registered new sensor.playstation_network entity: sensor.testuser_trophy_level
2025-07-08 02:37:41.989 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:1032 Registered new sensor.playstation_network entity: sensor.testuser_next_level
2025-07-08 02:37:41.989 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:1032 Registered new sensor.playstation_network entity: sensor.testuser_platinum_trophies
2025-07-08 02:37:41.989 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:1032 Registered new sensor.playstation_network entity: sensor.testuser_gold_trophies
2025-07-08 02:37:41.989 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:1032 Registered new sensor.playstation_network entity: sensor.testuser_silver_trophies
2025-07-08 02:37:41.990 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:1032 Registered new sensor.playstation_network entity: sensor.testuser_bronze_trophies
2025-07-08 02:37:41.990 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:1032 Registered new sensor.playstation_network entity: sensor.testuser_online_id
--------------------------- snapshot report summary ----------------------------
1 snapshot failed. 25 snapshots passed. 1 snapshot unused.

Re-run pytest with --snapshot-update to delete unused snapshots.
=========================== short test summary info ============================
FAILED tests/components/playstation_network/test_sensor.py::test_sensors - AssertionError: assert [+ received] == [- snapshot]
========================= 1 failed, 21 passed in 1.48s =========================</pre>
