From: "vdemeester" <vdemeester@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] docker-buildx: 0.12.1 -> 0.13.0
Date: Wed, 06 Mar 2024 09:37:57 +0000
Message-ID: <293635.c1980456525@nixpkgs.nixlore.dev>
In-Reply-To: <293635@nixpkgs.nixlore.dev>
References: <293635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293635#issuecomment-1980456525
X-GitHub-Login: vdemeester
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 293635` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages failed to build:

- python312Packages.jupyter-repo2docker
- python312Packages.jupyter-repo2docker.dist

  22 packages built:

- airlift
- airlift.dist
- apptainer
- apptainer-overriden-nixos
- charliecloud
- docker (docker_24)
- docker-buildx
- docker-client
- docker-gc
- docker-sbom
- docker_20_10
- docker_20_10.man
- docker_25
- fn-cli
- nvidia-docker
- pipework
- python311Packages.jupyter-repo2docker
- python311Packages.jupyter-repo2docker.dist
- singularity
- singularity-overriden-nixos
- udocker
- udocker.dist
