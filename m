From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python313Packages.aiomisc: 17.7.7 -> 17.7.8
Date: Wed, 09 Jul 2025 15:22:14 +0000
Message-ID: <423581.c3053061942@nixpkgs.nixlore.dev>
In-Reply-To: <423581@nixpkgs.nixlore.dev>
References: <423581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423581#issuecomment-3053061942
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result for [#423581](https://github.com/NixOS/nixpkgs/pull/423581)

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 423581 `

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/16172788296

---
### `x86_64-linux`

  :x: 1 package failed to build:

- home-assistant-component-tests.velbus

  :white_check_mark: 36 packages built:

- python312Packages.aio-pika
- python312Packages.aio-pika.dist
- python312Packages.aiofile
- python312Packages.aiofile.dist
- python312Packages.aiomisc
- python312Packages.aiomisc-pytest
- python312Packages.aiomisc-pytest.dist
- python312Packages.aiomisc.dist
- python312Packages.aiormq
- python312Packages.aiormq.dist
- python312Packages.caio
- python312Packages.caio.dist
- python312Packages.nixpkgs-updaters-library
- python312Packages.nixpkgs-updaters-library.dist
- python312Packages.nonbloat-db
- python312Packages.nonbloat-db.dist
- python312Packages.velbus-aio
- python312Packages.velbus-aio.dist
- python313Packages.aio-pika
- python313Packages.aio-pika.dist
- python313Packages.aiofile
- python313Packages.aiofile.dist
- python313Packages.aiomisc
- python313Packages.aiomisc-pytest
- python313Packages.aiomisc-pytest.dist
- python313Packages.aiomisc.dist
- python313Packages.aiormq
- python313Packages.aiormq.dist
- python313Packages.caio
- python313Packages.caio.dist
- python313Packages.nixpkgs-updaters-library
- python313Packages.nixpkgs-updaters-library.dist
- python313Packages.nonbloat-db
- python313Packages.nonbloat-db.dist
- python313Packages.velbus-aio
- python313Packages.velbus-aio.dist

---

Error logs: `x86_64-linux`

home-assistant-component-tests.velbus
<pre>2025-07-09 14:59:38.931 INFO     MainThread homeassistant.components.climate:entity_platform.py:367 Setting up velbus.climate
2025-07-09 14:59:38.931 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:1032 Registered new climate.velbus entity: climate.living_room_temperature
2025-07-09 14:59:38.932 INFO     MainThread homeassistant.setup:setup.py:393 Setting up select
2025-07-09 14:59:38.932 INFO     MainThread homeassistant.components.select:entity_platform.py:367 Setting up velbus.select
2025-07-09 14:59:38.933 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:1032 Registered new select.velbus entity: select.kitchen_select
2025-07-09 14:59:38.934 INFO     MainThread homeassistant.setup:setup.py:393 Setting up switch
2025-07-09 14:59:38.934 INFO     MainThread homeassistant.components.switch:entity_platform.py:367 Setting up velbus.switch
2025-07-09 14:59:38.934 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:1032 Registered new switch.velbus entity: switch.living_room_relayname
2025-07-09 14:59:38.935 INFO     MainThread homeassistant.setup:setup.py:393 Setting up sensor
2025-07-09 14:59:38.935 INFO     MainThread homeassistant.components.sensor:entity_platform.py:367 Setting up velbus.sensor
2025-07-09 14:59:38.937 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:1032 Registered new sensor.velbus entity: sensor.input_buttoncounter
2025-07-09 14:59:38.938 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:1032 Registered new sensor.velbus entity: sensor.input_buttoncounter_counter
2025-07-09 14:59:38.939 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:1032 Registered new sensor.velbus entity: sensor.living_room_temperature
2025-07-09 14:59:38.939 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:1032 Registered new sensor.velbus entity: sensor.input_sensornumber
2025-07-09 14:59:38.940 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:1032 Registered new sensor.velbus entity: sensor.input_lightsensor
--------------------------- snapshot report summary ----------------------------
1 snapshot failed. 29 snapshots passed.
=========================== short test summary info ============================
FAILED tests/components/velbus/test_init.py::test_device_registry - AssertionError: assert [+ received] == [- snapshot]
========================= 1 failed, 49 passed in 6.35s =========================</pre>

---
### `aarch64-linux`

  :white_check_mark: 37 packages built:

- home-assistant-component-tests.velbus
- python312Packages.aio-pika
- python312Packages.aio-pika.dist
- python312Packages.aiofile
- python312Packages.aiofile.dist
- python312Packages.aiomisc
- python312Packages.aiomisc-pytest
- python312Packages.aiomisc-pytest.dist
- python312Packages.aiomisc.dist
- python312Packages.aiormq
- python312Packages.aiormq.dist
- python312Packages.caio
- python312Packages.caio.dist
- python312Packages.nixpkgs-updaters-library
- python312Packages.nixpkgs-updaters-library.dist
- python312Packages.nonbloat-db
- python312Packages.nonbloat-db.dist
- python312Packages.velbus-aio
- python312Packages.velbus-aio.dist
- python313Packages.aio-pika
- python313Packages.aio-pika.dist
- python313Packages.aiofile
- python313Packages.aiofile.dist
- python313Packages.aiomisc
- python313Packages.aiomisc-pytest
- python313Packages.aiomisc-pytest.dist
- python313Packages.aiomisc.dist
- python313Packages.aiormq
- python313Packages.aiormq.dist
- python313Packages.caio
- python313Packages.caio.dist
- python313Packages.nixpkgs-updaters-library
- python313Packages.nixpkgs-updaters-library.dist
- python313Packages.nonbloat-db
- python313Packages.nonbloat-db.dist
- python313Packages.velbus-aio
- python313Packages.velbus-aio.dist

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 36 packages built:

- python312Packages.aio-pika
- python312Packages.aio-pika.dist
- python312Packages.aiofile
- python312Packages.aiofile.dist
- python312Packages.aiomisc
- python312Packages.aiomisc-pytest
- python312Packages.aiomisc-pytest.dist
- python312Packages.aiomisc.dist
- python312Packages.aiormq
- python312Packages.aiormq.dist
- python312Packages.caio
- python312Packages.caio.dist
- python312Packages.nixpkgs-updaters-library
- python312Packages.nixpkgs-updaters-library.dist
- python312Packages.nonbloat-db
- python312Packages.nonbloat-db.dist
- python312Packages.velbus-aio
- python312Packages.velbus-aio.dist
- python313Packages.aio-pika
- python313Packages.aio-pika.dist
- python313Packages.aiofile
- python313Packages.aiofile.dist
- python313Packages.aiomisc
- python313Packages.aiomisc-pytest
- python313Packages.aiomisc-pytest.dist
- python313Packages.aiomisc.dist
- python313Packages.aiormq
- python313Packages.aiormq.dist
- python313Packages.caio
- python313Packages.caio.dist
- python313Packages.nixpkgs-updaters-library
- python313Packages.nixpkgs-updaters-library.dist
- python313Packages.nonbloat-db
- python313Packages.nonbloat-db.dist
- python313Packages.velbus-aio
- python313Packages.velbus-aio.dist

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 36 packages built:

- python312Packages.aio-pika
- python312Packages.aio-pika.dist
- python312Packages.aiofile
- python312Packages.aiofile.dist
- python312Packages.aiomisc
- python312Packages.aiomisc-pytest
- python312Packages.aiomisc-pytest.dist
- python312Packages.aiomisc.dist
- python312Packages.aiormq
- python312Packages.aiormq.dist
- python312Packages.caio
- python312Packages.caio.dist
- python312Packages.nixpkgs-updaters-library
- python312Packages.nixpkgs-updaters-library.dist
- python312Packages.nonbloat-db
- python312Packages.nonbloat-db.dist
- python312Packages.velbus-aio
- python312Packages.velbus-aio.dist
- python313Packages.aio-pika
- python313Packages.aio-pika.dist
- python313Packages.aiofile
- python313Packages.aiofile.dist
- python313Packages.aiomisc
- python313Packages.aiomisc-pytest
- python313Packages.aiomisc-pytest.dist
- python313Packages.aiomisc.dist
- python313Packages.aiormq
- python313Packages.aiormq.dist
- python313Packages.caio
- python313Packages.caio.dist
- python313Packages.nixpkgs-updaters-library
- python313Packages.nixpkgs-updaters-library.dist
- python313Packages.nonbloat-db
- python313Packages.nonbloat-db.dist
- python313Packages.velbus-aio
- python313Packages.velbus-aio.dist
