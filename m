From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ext4magic: add patch to fix segfault
Date: Wed, 21 May 2025 11:15:04 +0000
Message-ID: <408805.rc2100013678@nixpkgs.nixlore.dev>
In-Reply-To: <408805.patch.704bda7d2028@nixpkgs.nixlore.dev>
References: <408805@nixpkgs.nixlore.dev> <408805.patch.704bda7d2028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408805#discussion_r2100013678
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ex/ext4magic/package.nix b/pkgs/by-name/ex/ext4magic/package.nix
> @@ -22,9 +22,13 @@ stdenv.mkDerivation rec {
>    patches = [
>      (fetchpatch {
>        url = "https://sourceforge.net/p/ext4magic/tickets/10/attachment/ext4magic-0.3.2-i_dir_acl.patch";
> -      sha256 = "1accydd8kigid68yir2fbihm3r3x8ws3iyznp25snkx41w6y6x8c";
> +      hash = "sha256-DHXjDQ+kT6uLuPb7ODRHfeRRYVxO5OiRafHFiVrzjKk=";

```
=> nix hash convert --to sri --hash-algo sha256 1accydd8kigid68yir2fbihm3r3x8ws3iyznp25snkx41w6y6x8c
sha256-DHXjDQ+kT6uLuPb7ODRHfeRRYVxO5OiRafHFiVrzjKk=
```
(unchanged)
