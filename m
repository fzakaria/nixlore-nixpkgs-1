From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] Ensure all jobset attributes evaluate, and check that in CT
Date: Tue, 28 Nov 2023 01:09:26 +0000
Message-ID: <269356.rc1406956858@nixpkgs.nixlore.dev>
In-Reply-To: <269356.patch.77d3093caa67@nixpkgs.nixlore.dev>
References: <269356@nixpkgs.nixlore.dev> <269356.patch.77d3093caa67@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269356#discussion_r1406956858
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -17907,19 +17907,19 @@ with pkgs;
> [...]
> +  python312Packages = python312.pkgs // { recurseForRelease = false; };
> +  python313Packages = python313.pkgs // { recurseForRelease = false; };
> +  pypyPackages = pypy.pkgs // { recurseForRelease = false; };
> +  pypy2Packages = pypy2.pkgs // { recurseForRelease = false; };
> +  pypy27Packages = pypy27.pkgs // { recurseForRelease = false; };
> +  pypy3Packages = pypy3.pkgs // { recurseForRelease = false; };
> +  pypy39Packages = pypy39.pkgs // { recurseForRelease = false; };
> +  pypy310Packages = pypy310.pkgs // { recurseForRelease = false; };

These changes are in the wrong commit.
