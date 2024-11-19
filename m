From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] runc: 1.1.15 -> 1.3.0
Date: Tue, 19 Nov 2024 04:27:05 +0000
Message-ID: <353610.c2484682088@nixpkgs.nixlore.dev>
In-Reply-To: <353610@nixpkgs.nixlore.dev>
References: <353610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353610#issuecomment-2484682088
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 353610`

---
### `x86_64-linux`

  :fast_forward: 1 package marked as broken and skipped:

- docker_24

  :white_check_mark: 36 packages built:

- airlift
- airlift.dist
- ansible-navigator
- ansible-navigator.dist
- apx
- apx-gui
- buildah
- buildah.man
- charliecloud
- cri-o
- cri-o.man
- devcontainer
- docker (docker_27)
- docker-gc
- docker-sbom
- docker_25
- docker_26
- flintlock
- fn-cli
- img
- k3s (k3s_1_31)
- k3s_1_28
- k3s_1_29
- k3s_1_30
- krunvm
- out-of-tree
- pipework
- podman
- podman.man
- python311Packages.jupyter-repo2docker
- python311Packages.jupyter-repo2docker.dist
- python312Packages.jupyter-repo2docker
- python312Packages.jupyter-repo2docker.dist
- runc
- runc.man
- tests.devShellTools.nixos

---
### `aarch64-linux`

  :fast_forward: 1 package marked as broken and skipped:

- docker_24

  :white_check_mark: 36 packages built:

- airlift
- airlift.dist
- ansible-navigator
- ansible-navigator.dist
- apx
- apx-gui
- buildah
- buildah.man
- charliecloud
- cri-o
- cri-o.man
- devcontainer
- docker (docker_27)
- docker-gc
- docker-sbom
- docker_25
- docker_26
- flintlock
- fn-cli
- img
- k3s (k3s_1_31)
- k3s_1_28
- k3s_1_29
- k3s_1_30
- krunvm
- out-of-tree
- pipework
- podman
- podman.man
- python311Packages.jupyter-repo2docker
- python311Packages.jupyter-repo2docker.dist
- python312Packages.jupyter-repo2docker
- python312Packages.jupyter-repo2docker.dist
- runc
- runc.man
- tests.devShellTools.nixos

---
### `aarch64-darwin`

  :fast_forward: 1 package marked as broken and skipped:

- img

  :white_check_mark: 1 package built:

- tests.devShellTools.nixos

---
### `x86_64-darwin`
x86 darwin test just hangs with
```bash
vm-test-run-docker-tools-nix-shell-x86_64-darwin> qemu-system-x86_64: Error: ret = [unknown hv_return value] (0x4, at ../accel/hvf/hvf-accel-ops.c:328)
