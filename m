From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] containerd: 1.7.23 -> 2.0.0
Date: Sun, 17 Nov 2024 20:50:32 +0000
Message-ID: <356618.c2481546934@nixpkgs.nixlore.dev>
In-Reply-To: <356618@nixpkgs.nixlore.dev>
References: <356618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356618#issuecomment-2481546934
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 356618`

---
### `aarch64-linux`

  :fast_forward: 1 package marked as broken and skipped:

- docker_24

  :x: 16 packages failed to build:

- airlift
- airlift.dist
- charliecloud
- devcontainer
- docker (docker_27)
- docker-gc
- docker-sbom
- docker_25
- docker_26
- fn-cli
- pipework
- python311Packages.jupyter-repo2docker
- python311Packages.jupyter-repo2docker.dist
- python312Packages.jupyter-repo2docker
- python312Packages.jupyter-repo2docker.dist
- tests.devShellTools.nixos

  :white_check_mark: 5 packages built:

- containerd
- containerd.doc
- containerd.man
- flintlock
- nomad-driver-containerd

Looks like `docker` [reuses our expression](https://github.com/NixOS/nixpkgs/blob/dae6c9d29ee93dc605a45d073120cf0c52543723/pkgs/applications/virtualization/docker/default.nix#L52-L65) for v1, ~~so we'll need to keep that around still~~ it can actually be fixed with a very easy override!
