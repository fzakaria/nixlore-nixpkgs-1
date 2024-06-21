From: "4evy" <4evy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] whatsapp-for-mac: init at 2.24.11.85
Date: Fri, 21 Jun 2024 10:20:13 +0000
Message-ID: <321464.rc1648764924@nixpkgs.nixlore.dev>
In-Reply-To: <321464.r2132329040@nixpkgs.nixlore.dev>
References: <321464@nixpkgs.nixlore.dev> <321464.r2132329040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321464#discussion_r1648764924
X-GitHub-Login: 4evy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/darwin/whatsapp/default.nix b/pkgs/os-specific/darwin/whatsapp/default.nix
> @@ -0,0 +1,45 @@
> +{ lib
> +, fetchzip
> +, stdenvNoCC
> +, makeWrapper
> +}:
> +
> +stdenvNoCC.mkDerivation rec {

```suggestion
stdenvNoCC.mkDerivation (finalAttrs: {
```

Using `rec` is discouraged

https://nix.dev/guides/best-practices#recursive-attribute-set-rec
