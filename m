From: "MisileLab" <MisileLab@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] docker_28: 28.2.2 -> 28.3.2, docker_25: 25.0.10 -> 25.0.11
Date: Mon, 07 Jul 2025 22:00:52 +0000
Message-ID: <422426.c3046631008@nixpkgs.nixlore.dev>
In-Reply-To: <422426@nixpkgs.nixlore.dev>
References: <422426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422426#issuecomment-3046631008
X-GitHub-Login: MisileLab
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 422426`

Logs: https://github.com/MisileLab/nixpkgs-review-gha/actions/runs/16128470584

---
### `x86_64-linux` (sandbox = true)

  :white_check_mark: 19 packages built:

- airlift
- airlift.dist
- charliecloud
- devcontainer
- docker (docker_28)
- docker-client
- docker-gc
- docker-language-server
- docker-sbom
- docker-vackup
- fn-cli
- pipework
- python312Packages.jupyter-repo2docker
- python312Packages.jupyter-repo2docker.dist
- python313Packages.jupyter-repo2docker
- python313Packages.jupyter-repo2docker.dist
- tarsum
- tests.devShellTools.nixos
- wrkflw

---
### `aarch64-linux` (sandbox = true)

  :x: 4 packages failed to build:

- devcontainer
- docker-language-server
- tests.devShellTools.nixos
- wrkflw

  :white_check_mark: 15 packages built:

- airlift
- airlift.dist
- charliecloud
- docker (docker_28)
- docker-client
- docker-gc
- docker-sbom
- docker-vackup
- fn-cli
- pipework
- python312Packages.jupyter-repo2docker
- python312Packages.jupyter-repo2docker.dist
- python313Packages.jupyter-repo2docker
- python313Packages.jupyter-repo2docker.dist
- tarsum

---

Error logs: `aarch64-linux`

devcontainer
<pre>
Done in 79.45s.
yarn run v1.22.22
$ node esbuild.js --production
Done in 1.35s.
buildPhase completed in 1 minutes 22 seconds
Running phase: installPhase
@nix { "action": "setPhase", "phase": "installPhase" }
Running phase: fixupPhase
@nix { "action": "setPhase", "phase": "fixupPhase" }
shrinking RPATHs of ELF executables and libraries in /nix/store/f4hmzqngh8z0i3p2mzscpdm75khwrj8i-devcontainer-0.77.0
shrinking /nix/store/f4hmzqngh8z0i3p2mzscpdm75khwrj8i-devcontainer-0.77.0/bin/devcontainer
shrinking /nix/store/f4hmzqngh8z0i3p2mzscpdm75khwrj8i-devcontainer-0.77.0/libexec/node_modules/@esbuild/linux-arm64/bin/esbuild
patchelf: cannot find section '.dynamic'. The input file is most likely statically linked
shrinking /nix/store/f4hmzqngh8z0i3p2mzscpdm75khwrj8i-devcontainer-0.77.0/libexec/node_modules/node-pty/build/Release/pty.node
checking for references to /build/ in /nix/store/f4hmzqngh8z0i3p2mzscpdm75khwrj8i-devcontainer-0.77.0...
patchelf: cannot find section '.dynamic'. The input file is most likely statically linked
patching script interpreter paths in /nix/store/f4hmzqngh8z0i3p2mzscpdm75khwrj8i-devcontainer-0.77.0
/nix/store/f4hmzqngh8z0i3p2mzscpdm75khwrj8i-devcontainer-0.77.0/libexec/scripts/gitAskPass.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/840zd1vd2kqwsraq0xfyrsrnrvsancjf-bash-5.2p37/bin/sh"
stripping (with command strip and flags -S -p) in  /nix/store/f4hmzqngh8z0i3p2mzscpdm75khwrj8i-devcontainer-0.77.0/libexec /nix/store/f4hmzqngh8z0i3p2mzscpdm75khwrj8i-devcontainer-0.77.0/bin</pre>

docker-language-server
<pre>∅  internal/cache
✓  internal/bake/hcl/parser (6ms)
✓  internal/bake/hcl (154ms)
∅  internal/configuration
∅  internal/pkg/cli
∅  internal/pkg/cli/metadata
✓  internal/compose (119ms)
∅  internal/pkg/lsp/textdocument
∅  internal/pkg/server
∅  internal/tliron/glsp
∅  internal/tliron/glsp/protocol
∅  internal/tliron/glsp/server
✓  internal/telemetry (4ms)
✓  internal/pkg/document (34ms)
✓  internal/types (10ms)

=== Skipped
=== SKIP: internal/bake/hcl TestLocalDockerfileForWindows (0.00s)

DONE 1305 tests, 1 skipped in 5.593s</pre>

wrkflw
<pre>   Compiling equivalent v1.0.2
   Compiling http v0.2.12
   Compiling tracing-core v0.1.33
   Compiling httparse v1.10.1
   Compiling utf16_iter v1.0.5
   Compiling tracing v0.1.41
   Compiling utf8_iter v1.0.4
   Compiling try-lock v0.2.5
   Compiling foreign-types-shared v0.1.1
   Compiling openssl v0.10.72
   Compiling write16 v1.0.0
   Compiling foreign-types v0.3.2
   Compiling want v0.3.1
   Compiling http-body v0.4.6
   Compiling num-integer v0.1.46
   Compiling zerofrom-derive v0.1.6
   Compiling yoke-derive v0.7.5
   Compiling serde_derive v1.0.219
   Compiling zerovec-derive v0.10.3
   Compiling displaydoc v0.2.5</pre>

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 15 packages built:

- airlift
- airlift.dist
- devcontainer
- docker (docker-client, docker_28)
- docker-gc
- docker-language-server
- docker-sbom
- docker-vackup
- fn-cli
- python312Packages.jupyter-repo2docker
- python312Packages.jupyter-repo2docker.dist
- python313Packages.jupyter-repo2docker
- python313Packages.jupyter-repo2docker.dist
- tarsum
- wrkflw

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 15 packages built:

- airlift
- airlift.dist
- devcontainer
- docker (docker-client, docker_28)
- docker-gc
- docker-language-server
- docker-sbom
- docker-vackup
- fn-cli
- python312Packages.jupyter-repo2docker
- python312Packages.jupyter-repo2docker.dist
- python313Packages.jupyter-repo2docker
- python313Packages.jupyter-repo2docker.dist
- tarsum
- wrkflw
