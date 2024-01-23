From: "Emantor" <Emantor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.labgrid: 23.0.4 -> 23.0.5, fix build
Date: Tue, 23 Jan 2024 08:12:23 +0000
Message-ID: <282984.rc1462868027@nixpkgs.nixlore.dev>
In-Reply-To: <282984.patch.7ea90f84d472@nixpkgs.nixlore.dev>
References: <282984@nixpkgs.nixlore.dev> <282984.patch.7ea90f84d472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282984#discussion_r1462868027
X-GitHub-Login: Emantor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/labgrid/default.nix b/pkgs/development/python-modules/labgrid/default.nix
> @@ -6,13 +6,15 @@
> [...]
>  , lib
>  , mock
> +, openssh
>  , packaging
>  , pexpect
>  , psutil
> -, pyserial
> +, pyserial-labgrid

`pyserial-labgrid` is not required for nixpkgs, since the patches are included within pyserial, see https://github.com/NixOS/nixpkgs/pull/113388.
