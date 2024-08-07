From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nf-core: init at 2.12.1
Date: Wed, 07 Aug 2024 05:21:16 +0000
Message-ID: <286496.rc1706396256@nixpkgs.nixlore.dev>
In-Reply-To: <286496.rc1705866501@nixpkgs.nixlore.dev>
References: <286496@nixpkgs.nixlore.dev> <286496.rc1705866501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286496#discussion_r1706396256
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -40114,4 +40114,6 @@ with pkgs;
>    dillo = callPackage ../by-name/di/dillo/package.nix {
>      fltk = fltk13;
>    };
> +
> +  nf-core =  with python3Packages; toPythonApplication nf-core;

~See my comment, https://github.com/NixOS/nixpkgs/pull/286496#discussion_r1706394531~
edited:
Please follow the @doronbehar 's suggestion.
