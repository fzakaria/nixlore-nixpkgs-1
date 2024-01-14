From: "mfrw" <mfrw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] containerd: 1.7.11 -> 1.7.12
Date: Sun, 14 Jan 2024 15:50:41 +0000
Message-ID: <280644.c1890988757@nixpkgs.nixlore.dev>
In-Reply-To: <280644@nixpkgs.nixlore.dev>
References: <280644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280644#issuecomment-1890988757
X-GitHub-Login: mfrw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 280644` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages failed to build:

- python312Packages.jupyter-repo2docker
- python312Packages.jupyter-repo2docker.dist

  21 packages built:

- airlift
- airlift.dist
- apptainer
- apptainer-overriden-nixos
- charliecloud
- containerd
- docker (docker_24)
- docker-gc
- docker-sbom
- docker_20_10
- docker_20_10.man
- flintlock
- fn-cli
- nvidia-docker
- pipework
- python311Packages.jupyter-repo2docker
- python311Packages.jupyter-repo2docker.dist
- singularity
- singularity-overriden-nixos
- udocker
- udocker.dist
