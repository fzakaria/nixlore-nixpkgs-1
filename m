From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-24.11] docker-compose: 2.30.0 -> 2.30.3
Date: Sun, 08 Dec 2024 17:04:43 +0000
Message-ID: <362310.c2526232046@nixpkgs.nixlore.dev>
In-Reply-To: <362310@nixpkgs.nixlore.dev>
References: <362310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362310#issuecomment-2526232046
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 362310`

---
### `x86_64-linux`

  :fast_forward: 1 package marked as broken and skipped:

- docker_24

  :x: 3 packages failed to build:

- charliecloud
- fn-cli
- tests.devShellTools.nixos

  :white_check_mark: 17 packages built:

- airlift
- airlift.dist
- arion
- arion.data
- devcontainer
- docker (docker_27)
- docker-client
- docker-compose
- docker-gc
- docker-sbom
- docker_25
- docker_26
- pipework
- python311Packages.jupyter-repo2docker
- python311Packages.jupyter-repo2docker.dist
- python312Packages.jupyter-repo2docker
- python312Packages.jupyter-repo2docker.dist

---
### `x86_64-darwin`

  :fast_forward: 1 package marked as broken and skipped:

- docker_24

  :x: 1 package failed to build:

- tests.devShellTools.nixos

  :white_check_mark: 16 packages built:

- airlift
- airlift.dist
- arion
- arion.data
- devcontainer
- docker (docker-client ,docker_27)
- docker-compose
- docker-gc
- docker-sbom
- docker_25
- docker_26
- fn-cli
- python311Packages.jupyter-repo2docker
- python311Packages.jupyter-repo2docker.dist
- python312Packages.jupyter-repo2docker
- python312Packages.jupyter-repo2docker.dist

---
### `aarch64-darwin`

  :fast_forward: 1 package marked as broken and skipped:

- docker_24

  :x: 1 package failed to build:

- tests.devShellTools.nixos

  :white_check_mark: 16 packages built:

- airlift
- airlift.dist
- arion
- arion.data
- devcontainer
- docker (docker-client ,docker_27)
- docker-compose
- docker-gc
- docker-sbom
- docker_25
- docker_26
- fn-cli
- python311Packages.jupyter-repo2docker
- python311Packages.jupyter-repo2docker.dist
- python312Packages.jupyter-repo2docker
- python312Packages.jupyter-repo2docker.dist

---

At least `fn-cli` and `charliecloud` build fine on `release-24.11` right now, so breaking here.
