From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [23.11] containerd: 1.7.11 -> 1.7.13
Date: Fri, 02 Feb 2024 20:23:19 +0000
Message-ID: <285510.r1860330436@nixpkgs.nixlore.dev>
In-Reply-To: <285510@nixpkgs.nixlore.dev>
References: <285510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285510#pullrequestreview-1860330436
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Deployed on on my systems,no issues. Tests are passing.

Result of `nixpkgs-review pr 285510` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  24 packages built:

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
- ignite
- nvidia-docker
- pipework
- python310Packages.jupyter-repo2docker
- python310Packages.jupyter-repo2docker.dist
- python311Packages.jupyter-repo2docker
- python311Packages.jupyter-repo2docker.dist
- singularity
- singularity-overriden-nixos
- udocker
- udocker.dist

Reviewed-by: LeSuisse <LeSuisse@users.noreply.github.com>
