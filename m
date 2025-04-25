From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] containerd: 2.0.4 -> 2.0.5
Date: Fri, 25 Apr 2025 01:25:01 +0000
Message-ID: <400137.r2792805065@nixpkgs.nixlore.dev>
In-Reply-To: <400137@nixpkgs.nixlore.dev>
References: <400137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400137#pullrequestreview-2792805065
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Seems tests are erroring due to nix-daemon issues? I have no idea...

In any case, they pass on my machine, and the package itself builds

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 400137`

---
### `x86_64-linux`

  :white_check_mark: 24 packages built:

- airlift
- airlift.dist
- charliecloud
- containerd
- containerd.doc
- containerd.man
- devcontainer
- docker (docker_27)
- docker-gc
- docker-language-server
- docker-sbom
- docker-vackup
- docker_25
- docker_26
- docker_28
- flintlock
- fn-cli
- nomad-driver-containerd
- pipework
- python312Packages.jupyter-repo2docker
- python312Packages.jupyter-repo2docker.dist
- python313Packages.jupyter-repo2docker
- python313Packages.jupyter-repo2docker.dist
- tests.devShellTools.nixos

Reviewed-by: getchoo <getchoo@users.noreply.github.com>
