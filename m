From: "xworld21" <xworld21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fastcap: init at 2.0
Date: Mon, 22 Jan 2024 09:06:42 +0000
Message-ID: <282133.rc1461538739@nixpkgs.nixlore.dev>
In-Reply-To: <282133.patch.f948faf059f1@nixpkgs.nixlore.dev>
References: <282133@nixpkgs.nixlore.dev> <282133.patch.f948faf059f1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282133#discussion_r1461538739
X-GitHub-Login: xworld21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fa/fastcap/package.nix b/pkgs/by-name/fa/fastcap/package.nix
> @@ -0,0 +1,88 @@
> +{ stdenv
> +, fetchzip
> +, ghostscript
> +, lib
> +, texlive

```suggestion
, texliveMedium
```
Packages should depend on prebuilt environments when possible (and also use `texliveMedium.withPackages` to add packages, instead of `texlive.combine`).
