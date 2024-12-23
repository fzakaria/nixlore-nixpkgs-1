From: "js6pak" <js6pak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] dotultimate: init at 2025.2.4
Date: Mon, 23 Dec 2024 03:15:42 +0000
Message-ID: <348402.rc1895194395@nixpkgs.nixlore.dev>
In-Reply-To: <348402.rc1832940585@nixpkgs.nixlore.dev>
References: <348402@nixpkgs.nixlore.dev> <348402.rc1832940585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348402#discussion_r1895194395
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

What's the alternative? Putting `mkJetBrainsAvaloniaProduct` into `pkgs/by-name` aswell? Or do you mean `pkgs/by-name/do/dotultimate`, would that even work?
