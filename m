From: "js6pak" <js6pak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] dotultimate: init at 2025.2.4
Date: Sun, 17 Nov 2024 17:43:16 +0000
Message-ID: <348402.rc1845547431@nixpkgs.nixlore.dev>
In-Reply-To: <348402.rc1832940585@nixpkgs.nixlore.dev>
References: <348402@nixpkgs.nixlore.dev> <348402.rc1832940585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348402#discussion_r1845547431
X-GitHub-Login: js6pak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -38874,4 +38875,6 @@ with pkgs;
>    dillo = callPackage ../by-name/di/dillo/package.nix {
>      fltk = fltk13;
>    };
> +
> +  dotultimate = recurseIntoAttrs (callPackages ../development/tools/misc/dotultimate {});

[`pkgs/by-name/README.md`](https://github.com/NixOS/nixpkgs/blob/799661e93525c7fa2c9acf645cafe82bab3ee261/pkgs/by-name/README.md#limitations) seems to still suggest using the category hierarchy for package sets.
