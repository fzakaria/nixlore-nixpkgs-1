From: "gusgibbon" <gusgibbon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Package openfoam-org and add openfoam NixOS module
Date: Fri, 25 Oct 2024 05:12:14 +0000
Message-ID: <329527.rc1816005470@nixpkgs.nixlore.dev>
In-Reply-To: <329527.rc1815577098@nixpkgs.nixlore.dev>
References: <329527@nixpkgs.nixlore.dev> <329527.rc1815577098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329527#discussion_r1816005470
X-GitHub-Login: gusgibbon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/openfoam-org/package.nix b/pkgs/by-name/op/openfoam-org/package.nix

Both of these PRs are for different forks of OpenFOAM, each with some fairly significant differences between them. I'm  not sure which one is more popular.

@razielgn, we should probably find a consistent way to make the binaries accessible across forks before these PRs are merged. I'm using a shell alias to load the OpenFOAM environment similar to how [arch](https://wiki.archlinux.org/title/OpenFOAM) does it, as the OpenFOAM bashrc is quite large, but I would be open to other methods.
