From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vectorcode: 0.6.12 -> 0.7.4
Date: Sat, 28 Jun 2025 17:08:38 +0000
Message-ID: <420770.c3015796822@nixpkgs.nixlore.dev>
In-Reply-To: <420770@nixpkgs.nixlore.dev>
References: <420770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420770#issuecomment-3015796822
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 420770`

Logs: https://github.com/GaetanLepage/nixpkgs-review-gha/actions/runs/15946171162

---
### `x86_64-linux` (sandbox = true)

  :white_check_mark: 3 packages built:

- vectorcode
- vectorcode.dist
- vimPlugins.vectorcode-nvim

---
### `aarch64-linux` (sandbox = true)

  :x: 3 packages failed to build:

- vectorcode
- vectorcode.dist
- vimPlugins.vectorcode-nvim

---

Error logs: `aarch64-linux`

vectorcode
<pre> - Adding vectorcode-0.7.4.dist-info/RECORD -> vectorcode-0.7.4.dist-info/RECORD
Successfully built vectorcode-0.7.4-py3-none-any.whl
Finished creating a wheel...
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { "action": "setPhase", "phase": "pythonRuntimeDepsCheckHook" }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for vectorcode-0.7.4-py3-none-any.whl
Finished executing pythonRuntimeDepsCheck
Running phase: installPhase
@nix { "action": "setPhase", "phase": "installPhase" }
Executing pypaInstallPhase
Successfully installed vectorcode-0.7.4-py3-none-any.whl
Error in cpuinfo: failed to parse the list of possible processors in /sys/devices/system/cpu/possible
Error in cpuinfo: failed to parse the list of present processors in /sys/devices/system/cpu/present
Error in cpuinfo: failed to parse both lists of possible and present processors
terminate called after throwing an instance of 'onnxruntime::OnnxRuntimeException'
  what():  /build/source/include/onnxruntime/core/common/logging/logging.h:371 static const onnxruntime::logging::Logger& onnxruntime::logging::LoggingManager::DefaultLogger() Attempt to use DefaultLogger but none has been registered.

/nix/store/7ifp6nsq49mqp37646m76psrgiq1xljj-stdenv-linux/setup: line 269:    66 Aborted                 (core dumped) $out/bin/vectorcode --print-completion=bash > vectorcode.bash</pre>

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 3 packages built:

- vectorcode
- vectorcode.dist
- vimPlugins.vectorcode-nvim

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 3 packages built:

- vectorcode
- vectorcode.dist
- vimPlugins.vectorcode-nvim
