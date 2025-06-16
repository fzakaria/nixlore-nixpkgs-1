From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.ical: 10.0.1 -> 10.0.3
Date: Mon, 16 Jun 2025 21:42:38 +0000
Message-ID: <417318.c2978246898@nixpkgs.nixlore.dev>
In-Reply-To: <417318@nixpkgs.nixlore.dev>
References: <417318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417318#issuecomment-2978246898
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 417318`
Commit: `38768420c22a0e8f58f8c786b7cbe84378305683`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- home-assistant-component-tests.husqvarna_automower

  :white_check_mark: 21 packages built:

- home-assistant-component-tests.google
- home-assistant-component-tests.local_calendar
- home-assistant-component-tests.local_todo
- home-assistant-component-tests.rainbird
- home-assistant-component-tests.remote_calendar
- python312Packages.aioautomower
- python312Packages.aioautomower.dist
- python312Packages.gcal-sync
- python312Packages.gcal-sync.dist
- python312Packages.ical
- python312Packages.ical.dist
- python312Packages.pyrainbird
- python312Packages.pyrainbird.dist
- python313Packages.aioautomower
- python313Packages.aioautomower.dist
- python313Packages.gcal-sync
- python313Packages.gcal-sync.dist
- python313Packages.ical
- python313Packages.ical.dist
- python313Packages.pyrainbird
- python313Packages.pyrainbird.dist

---

Error logs: `x86_64-linux`

home-assistant-component-tests.husqvarna_automower
<pre>2025-06-16 22:13:53.304 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:967 Registered new sensor.husqvarna_automower entity: sensor.test_mower_1_restricted_reason
2025-06-16 22:13:53.304 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:967 Registered new sensor.husqvarna_automower entity: sensor.test_mower_1_work_area
2025-06-16 22:13:53.304 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:967 Registered new sensor.husqvarna_automower entity: sensor.test_mower_1_front_lawn_progress
2025-06-16 22:13:53.304 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:967 Registered new sensor.husqvarna_automower entity: sensor.test_mower_1_my_lawn_progress
2025-06-16 22:13:53.304 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:967 Registered new sensor.husqvarna_automower entity: sensor.test_mower_1_front_lawn_last_time_completed
2025-06-16 22:13:53.304 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:967 Registered new sensor.husqvarna_automower entity: sensor.test_mower_1_my_lawn_last_time_completed
2025-06-16 22:13:53.304 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:967 Registered new switch.husqvarna_automower entity: switch.test_mower_1_enable_schedule
2025-06-16 22:13:53.304 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:967 Registered new switch.husqvarna_automower entity: switch.test_mower_1_avoid_springflowers
2025-06-16 22:13:53.304 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:967 Registered new switch.husqvarna_automower entity: switch.test_mower_1_avoid_danger_zone
2025-06-16 22:13:53.304 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:967 Registered new switch.husqvarna_automower entity: switch.test_mower_1_front_lawn
2025-06-16 22:13:53.304 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:967 Registered new switch.husqvarna_automower entity: switch.test_mower_1_back_lawn
2025-06-16 22:13:53.304 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:967 Registered new switch.husqvarna_automower entity: switch.test_mower_1_my_lawn
2025-06-16 22:13:53.304 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:967 Registered new device_tracker.husqvarna_automower entity: device_tracker.test_mower_1
2025-06-16 22:13:53.304 WARNING  MainThread asyncio:base_events.py:2029 Executing <Task pending name='Task-824' coro=<test_coordinator_automatic_registry_cleanup() running at /build/source/tests/components/husqvarna_automower/test_init.py:295> cb=[_run_until_complete_cb() at /nix/store/2mab9iiwhcqwk75qwvp3zv0bvbiaq6cs-python3-3.13.3/lib/python3.13/asyncio/base_events.py:181] created at /nix/store/2mab9iiwhcqwk75qwvp3zv0bvbiaq6cs-python3-3.13.3/lib/python3.13/asyncio/tasks.py:748> took 480.000 seconds
2025-06-16 22:21:53.304 WARNING  MainThread asyncio:base_events.py:2029 Executing <Task pending name='Task-824' coro=<test_coordinator_automatic_registry_cleanup() running at /build/source/tests/components/husqvarna_automower/test_init.py:298> cb=[_run_until_complete_cb() at /nix/store/2mab9iiwhcqwk75qwvp3zv0bvbiaq6cs-python3-3.13.3/lib/python3.13/asyncio/base_events.py:181] created at /nix/store/2mab9iiwhcqwk75qwvp3zv0bvbiaq6cs-python3-3.13.3/lib/python3.13/asyncio/tasks.py:748> took 480.000 seconds
--------------------------- snapshot report summary ----------------------------
92 snapshots passed.
=========================== short test summary info ============================
ERROR tests/components/husqvarna_automower/test_init.py::test_coordinator_automatic_registry_cleanup - KeyError: 'c7233734-b219-4287-a173-08e3643f89f0'
========================= 80 passed, 1 error in 14.77s =========================</pre>
