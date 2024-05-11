From: "Qyriad" <Qyriad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lix: init at 2.90-beta.1
Date: Sat, 11 May 2024 19:49:03 +0000
Message-ID: <310194.rc1597499128@nixpkgs.nixlore.dev>
In-Reply-To: <310194.patch.3388179c48fa@nixpkgs.nixlore.dev>
References: <310194@nixpkgs.nixlore.dev> <310194.patch.3388179c48fa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310194#discussion_r1597499128
X-GitHub-Login: Qyriad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/lix/default.nix b/pkgs/tools/package-management/lix/default.nix
> @@ -0,0 +1,48 @@
> +{ lib

Minor, but I think [all new packages are supposed to go by in `by-name`](https://github.com/NixOS/nixpkgs/blob/ec9c5bdaf8233cf4e13f51e1ac523183492dd792/pkgs/README.md) now, (and RFC formatted? that seems to be the convention but I couldn't find it written down)
