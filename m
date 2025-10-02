From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_tomlq:_0.1.6_=E2=86=92_0.2.2?=
Date: Thu, 02 Oct 2025 02:19:10 +0000
Message-ID: <390198.c3358761943@nixpkgs.nixlore.dev>
In-Reply-To: <390198@nixpkgs.nixlore.dev>
References: <390198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390198#issuecomment-3358761943
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 390198`
Commit: [`cecd3dbea25746fcf2a43672ab9803b6560ccf5b`](https://github.com/NixOS/nixpkgs/commit/cecd3dbea25746fcf2a43672ab9803b6560ccf5b) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/cecd3dbea25746fcf2a43672ab9803b6560ccf5b..pull/390198/head))
Merge: [`bdf77af5524a24de56663cf4ab37c669a8f6716c`](https://github.com/NixOS/nixpkgs/commit/bdf77af5524a24de56663cf4ab37c669a8f6716c)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/18179806889

---
### `x86_64-linux`

  :fast_forward: 1 package blacklisted:

- tests.nixos-functions.nixos-test

  :x: 4 packages failed to build:

- python312Packages.tianshou
- python312Packages.tianshou.dist
- python313Packages.tianshou
- python313Packages.tianshou.dist

  :white_check_mark: 72 packages built:

- minari (python313Packages.minari)
- minari.dist (python313Packages.minari.dist)
- nixpkgs-manual
- python312Packages.ale-py
- python312Packages.ale-py.dist
- python312Packages.brax
- python312Packages.brax.dist
- python312Packages.dalle-mini
- python312Packages.dalle-mini.dist
- python312Packages.evosax
- python312Packages.evosax.dist
- python312Packages.flax
- python312Packages.flax.dist
- python312Packages.flaxlib
- python312Packages.flaxlib.dist
- python312Packages.gymnasium
- python312Packages.gymnasium.dist
- python312Packages.minari
- python312Packages.minari.dist
- python312Packages.pettingzoo
- python312Packages.pettingzoo.dist
- python312Packages.shimmy
- python312Packages.shimmy.dist
- python312Packages.skrl
- python312Packages.skrl.dist
- python312Packages.stable-baselines3
- python312Packages.stable-baselines3.dist
- python312Packages.torchrl
- python312Packages.torchrl.dist
- python312Packages.tyro
- python312Packages.tyro.dist
- python312Packages.unsloth
- python312Packages.unsloth-zoo
- python312Packages.unsloth-zoo.dist
- python312Packages.unsloth.dist
- python312Packages.vqgan-jax
- python312Packages.vqgan-jax.dist
- python312Packages.waymax
- python312Packages.waymax.dist
- python313Packages.ale-py
- python313Packages.ale-py.dist
- python313Packages.brax
- python313Packages.brax.dist
- python313Packages.dalle-mini
- python313Packages.dalle-mini.dist
- python313Packages.evosax
- python313Packages.evosax.dist
- python313Packages.flax
- python313Packages.flax.dist
- python313Packages.flaxlib
- python313Packages.flaxlib.dist
- python313Packages.gymnasium
- python313Packages.gymnasium.dist
- python313Packages.pettingzoo
- python313Packages.pettingzoo.dist
- python313Packages.shimmy
- python313Packages.shimmy.dist
- python313Packages.skrl
- python313Packages.skrl.dist
- python313Packages.stable-baselines3
- python313Packages.stable-baselines3.dist
- python313Packages.tyro
- python313Packages.tyro.dist
- python313Packages.unsloth
- python313Packages.unsloth-zoo
- python313Packages.unsloth-zoo.dist
- python313Packages.unsloth.dist
- python313Packages.vqgan-jax
- python313Packages.vqgan-jax.dist
- python313Packages.waymax
- python313Packages.waymax.dist
- tomlq

---

Error logs: `x86_64-linux`

python312Packages.tianshou
<pre>Running phase: pytestCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pytestCheckPhase&quot; }
Executing pytestCheckPhase
pytest flags: -m pytest --ignore-glob=test/continuous --ignore-glob=test/discrete --ignore-glob=test/highlevel --ignore-glob=test/modelbased --ignore-glob=test/offline -k not\ \(test_attr_unwrapped\)\ and\ not\ \(test_batch\)\ and\ not\ \(test_vecenv\)
============================= test session starts ==============================
platform linux -- Python 3.12.11, pytest-8.4.1, pluggy-1.6.0
rootdir: /build/source
configfile: pyproject.toml
plugins: hypothesis-6.136.9
collecting ...
collecting 4 items
collecting 17 items
collecting 84 items
collecting 124 items
collecting 156 items
collected 156 items / 70 deselected / 86 selected

test/base/test_action_space_sampling.py ....                             [  4%]
test/base/test_buffer.py ..................                              [ 25%]
test/base/test_collector.py ........../nix/store/g39sc31im41rn8zmsa76yrpjiqkxg1sw-pytest-check-hook/nix-support/setup-hook: line 23:   594 Killed                     /nix/store/zsbkvanzzx4dd5va9ivsx83rs12d4dsv-python3-3.12.11/bin/python3.12 &quot;${flagsArray[@]}&quot;</pre>

python313Packages.tianshou
<pre>Executing pythonImportsCheckPhase
Check whether the following modules can be imported: tianshou
Running phase: pytestCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pytestCheckPhase&quot; }
Executing pytestCheckPhase
pytest flags: -m pytest --ignore-glob=test/continuous --ignore-glob=test/discrete --ignore-glob=test/highlevel --ignore-glob=test/modelbased --ignore-glob=test/offline -k not\ \(test_attr_unwrapped\)\ and\ not\ \(test_batch\)\ and\ not\ \(test_vecenv\)
============================= test session starts ==============================
platform linux -- Python 3.13.7, pytest-8.4.1, pluggy-1.6.0
rootdir: /build/source
configfile: pyproject.toml
plugins: hypothesis-6.136.9
collecting ...
collecting 4 items
collecting 17 items
collecting 154 items
collected 156 items / 70 deselected / 86 selected

test/base/test_action_space_sampling.py ....                             [  4%]
test/base/test_buffer.py ..................                              [ 25%]
test/base/test_collector.py ........../nix/store/zycbp85r8hvm2mpdaginn4076bxik62x-pytest-check-hook/nix-support/setup-hook: line 23:   595 Killed                     /nix/store/829wb290i87wngxlh404klwxql5v18p4-python3-3.13.7/bin/python3.13 &quot;${flagsArray[@]}&quot;</pre>

---
### `aarch64-linux`

  :fast_forward: 1 package blacklisted:

- tests.nixos-functions.nixos-test

  :x: 4 packages failed to build:

- python312Packages.tianshou
- python312Packages.tianshou.dist
- python313Packages.tianshou
- python313Packages.tianshou.dist

  :white_check_mark: 70 packages built:

- minari (python313Packages.minari)
- minari.dist (python313Packages.minari.dist)
- nixpkgs-manual
- python312Packages.ale-py
- python312Packages.ale-py.dist
- python312Packages.brax
- python312Packages.brax.dist
- python312Packages.dalle-mini
- python312Packages.dalle-mini.dist
- python312Packages.evosax
- python312Packages.evosax.dist
- python312Packages.flax
- python312Packages.flax.dist
- python312Packages.flaxlib
- python312Packages.flaxlib.dist
- python312Packages.gymnasium
- python312Packages.gymnasium.dist
- python312Packages.minari
- python312Packages.minari.dist
- python312Packages.pettingzoo
- python312Packages.pettingzoo.dist
- python312Packages.shimmy
- python312Packages.shimmy.dist
- python312Packages.skrl
- python312Packages.skrl.dist
- python312Packages.stable-baselines3
- python312Packages.stable-baselines3.dist
- python312Packages.tyro
- python312Packages.tyro.dist
- python312Packages.unsloth
- python312Packages.unsloth-zoo
- python312Packages.unsloth-zoo.dist
- python312Packages.unsloth.dist
- python312Packages.vqgan-jax
- python312Packages.vqgan-jax.dist
- python312Packages.waymax
- python312Packages.waymax.dist
- python313Packages.ale-py
- python313Packages.ale-py.dist
- python313Packages.brax
- python313Packages.brax.dist
- python313Packages.dalle-mini
- python313Packages.dalle-mini.dist
- python313Packages.evosax
- python313Packages.evosax.dist
- python313Packages.flax
- python313Packages.flax.dist
- python313Packages.flaxlib
- python313Packages.flaxlib.dist
- python313Packages.gymnasium
- python313Packages.gymnasium.dist
- python313Packages.pettingzoo
- python313Packages.pettingzoo.dist
- python313Packages.shimmy
- python313Packages.shimmy.dist
- python313Packages.skrl
- python313Packages.skrl.dist
- python313Packages.stable-baselines3
- python313Packages.stable-baselines3.dist
- python313Packages.tyro
- python313Packages.tyro.dist
- python313Packages.unsloth
- python313Packages.unsloth-zoo
- python313Packages.unsloth-zoo.dist
- python313Packages.unsloth.dist
- python313Packages.vqgan-jax
- python313Packages.vqgan-jax.dist
- python313Packages.waymax
- python313Packages.waymax.dist
- tomlq

---

Error logs: `aarch64-linux`

python312Packages.tianshou
<pre>Error in cpuinfo: failed to parse the list of present processors in /sys/devices/system/cpu/present
Error in cpuinfo: failed to parse both lists of possible and present processors
Running phase: pytestCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pytestCheckPhase&quot; }
Executing pytestCheckPhase
pytest flags: -m pytest --ignore-glob=test/continuous --ignore-glob=test/discrete --ignore-glob=test/highlevel --ignore-glob=test/modelbased --ignore-glob=test/offline -k not\ \(test_attr_unwrapped\)\ and\ not\ \(test_batch\)\ and\ not\ \(test_vecenv\)
============================= test session starts ==============================
platform linux -- Python 3.12.11, pytest-8.4.1, pluggy-1.6.0
rootdir: /build/source
configfile: pyproject.toml
plugins: hypothesis-6.136.9
collecting ...
collecting 4 items
collecting 17 items
collecting 124 items
collected 156 items / 70 deselected / 86 selected

test/base/test_action_space_sampling.py ....                             [  4%]
test/base/test_buffer.py ..................                              [ 25%]
test/base/test_collector.py ........../nix/store/7008anaafavnjn152r00aazqzsksqms7-pytest-check-hook/nix-support/setup-hook: line 23:   594 Killed                     /nix/store/fnxv8pc5hsxx9qm8xb9w25i1r3cvsxw9-python3-3.12.11/bin/python3.12 &quot;${flagsArray[@]}&quot;</pre>

python313Packages.tianshou
<pre>Error in cpuinfo: failed to parse the list of present processors in /sys/devices/system/cpu/present
Error in cpuinfo: failed to parse both lists of possible and present processors
Running phase: pytestCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pytestCheckPhase&quot; }
Executing pytestCheckPhase
pytest flags: -m pytest --ignore-glob=test/continuous --ignore-glob=test/discrete --ignore-glob=test/highlevel --ignore-glob=test/modelbased --ignore-glob=test/offline -k not\ \(test_attr_unwrapped\)\ and\ not\ \(test_batch\)\ and\ not\ \(test_vecenv\)
============================= test session starts ==============================
platform linux -- Python 3.13.7, pytest-8.4.1, pluggy-1.6.0
rootdir: /build/source
configfile: pyproject.toml
plugins: hypothesis-6.136.9
collecting ...
collecting 4 items
collecting 17 items
collecting 154 items
collected 156 items / 70 deselected / 86 selected

test/base/test_action_space_sampling.py ....                             [  4%]
test/base/test_buffer.py ..................                              [ 25%]
test/base/test_collector.py ........../nix/store/qp3lildwmia2mg459dv0cghyyx4d199d-pytest-check-hook/nix-support/setup-hook: line 23:   595 Killed                     /nix/store/a65r9k46dxhyx2gn60bpx7j62anjdjr7-python3-3.13.7/bin/python3.13 &quot;${flagsArray[@]}&quot;</pre>

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 6 packages built:

- nixpkgs-manual
- python312Packages.flaxlib
- python312Packages.flaxlib.dist
- python313Packages.flaxlib
- python313Packages.flaxlib.dist
- tomlq

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 6 packages built:

- nixpkgs-manual
- python312Packages.flaxlib
- python312Packages.flaxlib.dist
- python313Packages.flaxlib
- python313Packages.flaxlib.dist
- tomlq
