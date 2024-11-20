From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cinny-desktop: fix build failure
Date: Wed, 20 Nov 2024 07:15:11 +0000
Message-ID: <357482.rc1849674312@nixpkgs.nixlore.dev>
In-Reply-To: <357482.patch.7d6d354a1535@nixpkgs.nixlore.dev>
References: <357482@nixpkgs.nixlore.dev> <357482.patch.7d6d354a1535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357482#discussion_r1849674312
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ci/cinny-desktop/package.nix b/pkgs/by-name/ci/cinny-desktop/package.nix
> @@ -83,7 +92,7 @@ rustPlatform.buildRustPackage rec {
>      ]
>      ++ lib.optionals stdenv.hostPlatform.isLinux [
>        glib-networking
> -      libayatana-appindicator
> +      # libayatana-appindicator

```suggestion
```
