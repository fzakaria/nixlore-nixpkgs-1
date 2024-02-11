From: "aikooo7" <aikooo7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_docker_24.0.5_=E2=86=92_25.0.3?=
Date: Sun, 11 Feb 2024 18:41:07 +0000
Message-ID: <288018.c1937834399@nixpkgs.nixlore.dev>
In-Reply-To: <288018@nixpkgs.nixlore.dev>
References: <288018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288018#issuecomment-1937834399
X-GitHub-Login: aikooo7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Result of `nixpkgs-review pr 288018` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)
>
>   2 packages marked as broken and skipped:
>
>
- python312Packages.jupyter-repo2docker
>
- python312Packages.jupyter-repo2docker.dist
>
>
>
>   18 packages built:
>
>
- airlift
>
- airlift.dist
>
- apptainer
>
- apptainer-overriden-nixos
>
- charliecloud
>
- docker (docker_25)
>
- docker-client
>
- docker-gc
>
- docker-sbom
>
- fn-cli
>
- nvidia-docker
>
- pipework
>
- python311Packages.jupyter-repo2docker
>
- python311Packages.jupyter-repo2docker.dist
>
- singularity
>
- singularity-overriden-nixos
>
- udocker
>
- udocker.dist
>
>
>

Both python312Packages.jupyter-repo2docker and python312Packages.jupyter-repo2docker.dist are broken (in machine) even when trying to build based on master branch, so it is not broken because of my changes?
