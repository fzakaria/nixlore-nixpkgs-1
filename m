From: "Cryolitia" <Cryolitia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nordic: fix ERROR: noBrokenSymlink
Date: Sat, 08 Feb 2025 21:57:01 +0000
Message-ID: <380464.rc1947962478@nixpkgs.nixlore.dev>
In-Reply-To: <380464.rc1947961884@nixpkgs.nixlore.dev>
References: <380464@nixpkgs.nixlore.dev> <380464.rc1947961884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380464#discussion_r1947962478
X-GitHub-Login: Cryolitia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/themes/nordic/default.nix b/pkgs/data/themes/nordic/default.nix
> @@ -8,7 +8,6 @@
>    plasma-framework,
>    plasma-workspace,
>  }:
> -

> nixfmt did that

just leave it to the next time treefmt lol, but I don't oppose it so strongly.
