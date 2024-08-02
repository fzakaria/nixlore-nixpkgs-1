From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fyne: init at 2.5.0
Date: Fri, 02 Aug 2024 07:43:41 +0000
Message-ID: <303010.rc1701438475@nixpkgs.nixlore.dev>
In-Reply-To: <303010.patch.87798077cfdc@nixpkgs.nixlore.dev>
References: <303010@nixpkgs.nixlore.dev> <303010.patch.87798077cfdc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303010#discussion_r1701438475
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fy/fyne/package.nix b/pkgs/by-name/fy/fyne/package.nix
> @@ -0,0 +1,52 @@
> [...]
> +  libXcursor,
> +  libXinerama,
> +  libXi,
> +  libXrandr,
> +  libXxf86vm,
> +  pkg-config,
> +  stdenv,
> +  Carbon,

If `darwin` is imported directly here, with the suggestions below this package can be made "stand-alone", i.e. not needing changes in `pkgs/top-level/all-packages.nix`.
```suggestion
  darwin,
```
