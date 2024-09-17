From: "nicoonoclaste" <nicoonoclaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] go-md2man: 2.0.4 -> 2.0.5
Date: Tue, 17 Sep 2024 14:57:21 +0000
Message-ID: <342377.c2356132066@nixpkgs.nixlore.dev>
In-Reply-To: <342377@nixpkgs.nixlore.dev>
References: <342377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342377#issuecomment-2356132066
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 342377` run on aarch64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  6 packages marked as broken and skipped:

- apx
- docker_24
- img
- nemu
- ostree-rs-ext
- toolbox

  36 packages failed to build:

- airlift
- airlift.dist
- ansible-navigator
- ansible-navigator.dist
- bk
- buildah
- buildah-unwrapped
- buildah-unwrapped.man
- buildah.man
- devcontainer
- docker (docker-client ,docker_27)
- docker-gc
- docker-sbom
- docker_25
- docker_26
- fn-cli
- haskellPackages.nvfetcher
- haskellPackages.nvfetcher.doc
- maker-panel
- nix-prefetch-docker
- nvfetcher
- out-of-tree
- picocom
- podman
- podman.man
- python311Packages.jupyter-repo2docker
- python311Packages.jupyter-repo2docker.dist
- python312Packages.jupyter-repo2docker
- python312Packages.jupyter-repo2docker.dist
- qmk
- qmk.dist
- skopeo
- skopeo.man
- teensy-loader-cli
- tests.devShellTools.nixos
- umoci

  3 packages built:

- go-md2man
- vgrep
- zfs-prune-snapshots
