From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.gios: 6.0.0 -> 6.1.0
Date: Sun, 06 Jul 2025 23:49:37 +0000
Message-ID: <423053.c3043148831@nixpkgs.nixlore.dev>
In-Reply-To: <423053@nixpkgs.nixlore.dev>
References: <423053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423053#issuecomment-3043148831
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 423053`
Commit: `c8dc288b70376c5a6e35d27e59a84f7c824c5267`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- home-assistant-component-tests.gios

  :white_check_mark: 4 packages built:

- python312Packages.gios
- python312Packages.gios.dist
- python313Packages.gios
- python313Packages.gios.dist

---

Error logs: `x86_64-linux`

home-assistant-component-tests.gios
<pre>              ~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^
KeyError: 'Identyfikator stacji'
--------------------------- snapshot report summary ----------------------------
27 snapshots unused.

Re-run pytest with --snapshot-update to delete unused snapshots.
=========================== short test summary info ============================
FAILED tests/components/gios/test_config_flow.py::test_show_form - KeyError: 'Identyfikator stacji'
FAILED tests/components/gios/test_config_flow.py::test_invalid_sensor_data - KeyError: 'Identyfikator stacji'
FAILED tests/components/gios/test_config_flow.py::test_cannot_connect - KeyError: 'Identyfikator stacji'
FAILED tests/components/gios/test_config_flow.py::test_create_entry - KeyError: 'Identyfikator stacji'
FAILED tests/components/gios/test_diagnostics.py::test_entry_diagnostics - AssertionError
FAILED tests/components/gios/test_init.py::test_async_setup_entry - assert None is not None
FAILED tests/components/gios/test_init.py::test_unload_entry - AssertionError: assert <ConfigEntryState.SETUP_ERROR: 'setup_error'> is <Co...
FAILED tests/components/gios/test_init.py::test_remove_air_quality_entities - AssertionError: assert RegistryEntry(entity_id='air_quality.home', unique_i...
FAILED tests/components/gios/test_sensor.py::test_sensor - assert []
FAILED tests/components/gios/test_sensor.py::test_availability - assert None
FAILED tests/components/gios/test_sensor.py::test_invalid_indexes - assert None
FAILED tests/components/gios/test_sensor.py::test_unique_id_migration - AssertionError: assert '123-pm2.5' == '123-pm25'
========================= 12 failed, 5 passed in 0.59s =========================</pre>
