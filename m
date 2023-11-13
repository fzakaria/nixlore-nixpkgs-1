From: "azahi" <azahi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kew: init at 1.5.2
Date: Mon, 13 Nov 2023 15:15:50 +0000
Message-ID: <267234.rc1391255642@nixpkgs.nixlore.dev>
In-Reply-To: <267234.patch.d9de3b491ff8@nixpkgs.nixlore.dev>
References: <267234@nixpkgs.nixlore.dev> <267234.patch.d9de3b491ff8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267234#discussion_r1391255642
X-GitHub-Login: azahi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ke/kew/package.nix b/pkgs/by-name/ke/kew/package.nix
> @@ -0,0 +1,38 @@
> [...]
> +, fftwFloat
> +, chafa
> +, freeimage
> +, glib
> +, pkg-config
> +}:
> +
> +stdenv.mkDerivation {

```suggestion
stdenv.mkDerivation rec {
```
