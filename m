From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_tomlq:_0.1.6_=E2=86=92_0.2.2?=
Date: Tue, 30 Sep 2025 22:44:26 +0000
Message-ID: <390198.c3354026946@nixpkgs.nixlore.dev>
In-Reply-To: <390198@nixpkgs.nixlore.dev>
References: <390198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390198#issuecomment-3354026946
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 390198`
Commit: [`d272757cbd52920fd60bc6558a1753d9a4dfd642`](https://github.com/NixOS/nixpkgs/commit/d272757cbd52920fd60bc6558a1753d9a4dfd642) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/d272757cbd52920fd60bc6558a1753d9a4dfd642..pull/390198/head))
Merge: [`ed8ad9f26862ee573048232454be41c2875107a8`](https://github.com/NixOS/nixpkgs/commit/ed8ad9f26862ee573048232454be41c2875107a8)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/18145271943

---
### `x86_64-linux`

  :x: 74 packages failed to build:

- minari (python313Packages.minari)
- minari.dist (python313Packages.minari.dist)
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
- python312Packages.tianshou
- python312Packages.tianshou.dist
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
- python313Packages.tianshou
- python313Packages.tianshou.dist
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

  :white_check_mark: 1 package built:

- tomlq

---

Error logs: `x86_64-linux`

python312Packages.flaxlib
<pre>Using pypaBuildPhase
Sourcing python-runtime-deps-check-hook
Using pythonRuntimeDepsCheckHook
Sourcing pypa-install-hook
Using pypaInstallPhase
Sourcing python-imports-check-hook.sh
Using pythonImportsCheckPhase
Sourcing python-namespaces-hook
Sourcing python-catch-conflicts-hook.sh
Running phase: unpackPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;unpackPhase&quot; }
unpacking source archive /nix/store/9jw0vsq5pgwxc45m2camcqf9b01dz6k1-source
source root is source/flaxlib_src
setting SOURCE_DATE_EPOCH to timestamp 315619200 of file &quot;source/flaxlib_src/uv.lock&quot;
Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }

	ERROR:
	The version of the flaxlib python package (0.0.1) does not match the one in its pyproject.toml file (&quot;0.0.1&quot;)
	Please update the version attribute of the nix python3Packages.flaxlib package.</pre>

---
### `aarch64-linux`

  :x: 72 packages failed to build:

- minari (python313Packages.minari)
- minari.dist (python313Packages.minari.dist)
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
- python312Packages.tianshou
- python312Packages.tianshou.dist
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
- python313Packages.tianshou
- python313Packages.tianshou.dist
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

  :white_check_mark: 1 package built:

- tomlq

---

Error logs: `aarch64-linux`

python312Packages.flaxlib
<pre>Using pypaBuildPhase
Sourcing python-runtime-deps-check-hook
Using pythonRuntimeDepsCheckHook
Sourcing pypa-install-hook
Using pypaInstallPhase
Sourcing python-imports-check-hook.sh
Using pythonImportsCheckPhase
Sourcing python-namespaces-hook
Sourcing python-catch-conflicts-hook.sh
Running phase: unpackPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;unpackPhase&quot; }
unpacking source archive /nix/store/9jw0vsq5pgwxc45m2camcqf9b01dz6k1-source
source root is source/flaxlib_src
setting SOURCE_DATE_EPOCH to timestamp 315619200 of file &quot;source/flaxlib_src/uv.lock&quot;
Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }

	ERROR:
	The version of the flaxlib python package (0.0.1) does not match the one in its pyproject.toml file (&quot;0.0.1&quot;)
	Please update the version attribute of the nix python3Packages.flaxlib package.</pre>

---
### `x86_64-darwin` (sandbox = true)

  :x: 4 packages failed to build:

- python312Packages.flaxlib
- python312Packages.flaxlib.dist
- python313Packages.flaxlib
- python313Packages.flaxlib.dist

  :white_check_mark: 1 package built:

- tomlq

---

Error logs: `x86_64-darwin`

python312Packages.flaxlib
<pre>Using pypaBuildPhase
Sourcing python-runtime-deps-check-hook
Using pythonRuntimeDepsCheckHook
Sourcing pypa-install-hook
Using pypaInstallPhase
Sourcing python-imports-check-hook.sh
Using pythonImportsCheckPhase
Sourcing python-namespaces-hook
Sourcing python-catch-conflicts-hook.sh
Running phase: unpackPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;unpackPhase&quot; }
unpacking source archive /nix/store/9jw0vsq5pgwxc45m2camcqf9b01dz6k1-source
source root is source/flaxlib_src
setting SOURCE_DATE_EPOCH to timestamp 315619200 of file &quot;source/flaxlib_src/uv.lock&quot;
Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }

	ERROR:
	The version of the flaxlib python package (0.0.1) does not match the one in its pyproject.toml file (&quot;0.0.1&quot;)
	Please update the version attribute of the nix python3Packages.flaxlib package.</pre>

---
### `aarch64-darwin` (sandbox = true)

  :x: 4 packages failed to build:

- python312Packages.flaxlib
- python312Packages.flaxlib.dist
- python313Packages.flaxlib
- python313Packages.flaxlib.dist

  :white_check_mark: 1 package built:

- tomlq

---

Error logs: `aarch64-darwin`

python312Packages.flaxlib
<pre>Using pypaBuildPhase
Sourcing python-runtime-deps-check-hook
Using pythonRuntimeDepsCheckHook
Sourcing pypa-install-hook
Using pypaInstallPhase
Sourcing python-imports-check-hook.sh
Using pythonImportsCheckPhase
Sourcing python-namespaces-hook
Sourcing python-catch-conflicts-hook.sh
Running phase: unpackPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;unpackPhase&quot; }
unpacking source archive /nix/store/9jw0vsq5pgwxc45m2camcqf9b01dz6k1-source
source root is source/flaxlib_src
setting SOURCE_DATE_EPOCH to timestamp 315619200 of file &quot;source/flaxlib_src/uv.lock&quot;
Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }

	ERROR:
	The version of the flaxlib python package (0.0.1) does not match the one in its pyproject.toml file (&quot;0.0.1&quot;)
	Please update the version attribute of the nix python3Packages.flaxlib package.</pre>
