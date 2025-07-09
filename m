From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python313Packages.pytraccar: 2.1.1 -> 3.0.0
Date: Wed, 09 Jul 2025 21:26:29 +0000
Message-ID: <423893.c3054103754@nixpkgs.nixlore.dev>
In-Reply-To: <423893@nixpkgs.nixlore.dev>
References: <423893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423893#issuecomment-3054103754
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 423893`
Commit: `8232ecf4022fb55986d1d51fae879296329cc299`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- home-assistant-component-tests.traccar_server

  :white_check_mark: 3 packages built:

- home-assistant-component-tests.traccar
- python313Packages.pytraccar
- python313Packages.pytraccar.dist

---

Error logs: `x86_64-linux`

home-assistant-component-tests.traccar_server
<pre>    return self._bind(args, kwargs)
           ~~~~~~~~~~^^^^^^^^^^^^^^
  File "/nix/store/sd81bvmch7njdpwx3lkjslixcbj5mivz-python3-3.13.4/lib/python3.13/inspect.py", line 3263, in _bind
    raise TypeError('missing a required argument: {arg!r}'. \
                    format(arg=param_name)) from None
TypeError: missing a required argument: 'token'
--------------------------- snapshot report summary ----------------------------
3 snapshots unused.

Re-run pytest with --snapshot-update to delete unused snapshots.
=========================== short test summary info ============================
FAILED tests/components/traccar_server/test_config_flow.py::test_form - AssertionError: assert <FlowResultType.FORM: 'form'> is <FlowResultType.CRE...
FAILED tests/components/traccar_server/test_config_flow.py::test_form_cannot_connect[TraccarException-cannot_connect] - AssertionError: assert {'base': 'unknown'} == {'base': 'cannot_connect'}
FAILED tests/components/traccar_server/test_config_flow.py::test_form_cannot_connect[Exception-unknown] - AssertionError: assert <FlowResultType.FORM: 'form'> is <FlowResultType.CRE...
FAILED tests/components/traccar_server/test_config_flow.py::test_options - assert False
FAILED tests/components/traccar_server/test_config_flow.py::test_abort_already_configured - assert False
FAILED tests/components/traccar_server/test_diagnostics.py::test_entry_diagnostics - AssertionError
FAILED tests/components/traccar_server/test_diagnostics.py::test_device_diagnostics - assert 0 == 1
FAILED tests/components/traccar_server/test_diagnostics.py::test_device_diagnostics_with_disabled_entity - assert 0 == 1
============================== 8 failed in 0.42s ===============================</pre>
