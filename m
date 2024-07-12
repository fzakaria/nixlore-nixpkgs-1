From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] everest-mons: init at 2.0.0
Date: Fri, 12 Jul 2024 00:03:49 +0000
Message-ID: <294416.rc1674837932@nixpkgs.nixlore.dev>
In-Reply-To: <294416.r2173332135@nixpkgs.nixlore.dev>
References: <294416@nixpkgs.nixlore.dev> <294416.r2173332135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294416#discussion_r1674837932
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -40614,4 +40614,6 @@ with pkgs;
>    dillo = callPackage ../by-name/di/dillo/package.nix {
>      fltk = fltk13;
>    };
> +
> +  everest-mons = with python3Packages; toPythonApplication mons;

How about moving to `pkgs/by-name`?
