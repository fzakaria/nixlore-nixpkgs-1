From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] docker_24: 24.0.5 -> 24.0.9
Date: Mon, 13 May 2024 15:31:41 +0000
Message-ID: <311392.r2053042986@nixpkgs.nixlore.dev>
In-Reply-To: <311392@nixpkgs.nixlore.dev>
References: <311392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311392#pullrequestreview-2053042986
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

No new failures on Linux aarch64 and tests are passing.

Result of `nixpkgs-review pr 311392` run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- devcontainer

  21 packages built:

- airlift
- airlift.dist
- apptainer
- apptainer-overriden-nixos
- charliecloud
- docker
- docker-client
- docker-gc
- docker-sbom
- fn-cli
- nvidia-docker
- pipework
- python311Packages.jupyter-repo2docker
- python311Packages.jupyter-repo2docker.dist
- python312Packages.jupyter-repo2docker
- python312Packages.jupyter-repo2docker.dist
- singularity
- singularity-overriden-nixos
- tarsum
- udocker
- udocker.dist

Reviewed-by: LeSuisse <LeSuisse@users.noreply.github.com>
