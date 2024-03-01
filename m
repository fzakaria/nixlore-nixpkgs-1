From: "itslychee" <itslychee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Fcitx5-rose-pine
Date: Fri, 01 Mar 2024 02:34:36 +0000
Message-ID: <292478.rc1508413768@nixpkgs.nixlore.dev>
In-Reply-To: <292478.patch.66a244df2b26@nixpkgs.nixlore.dev>
References: <292478@nixpkgs.nixlore.dev> <292478.patch.66a244df2b26@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292478#discussion_r1508413768
X-GitHub-Login: itslychee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fc/fcitx5-rose-pine/package.nix b/pkgs/by-name/fc/fcitx5-rose-pine/package.nix
> @@ -0,0 +1,33 @@
> +{ stdenvNoCC
> +, fetchFromGitHub
> +, lib
> +}:
> +
> +stdenvNoCC.mkDerivation (finalAttrs: {

```suggestion
stdenvNoCC.mkDerivation {
```
passing finalAttrs as an argument is optional, you can omit this part as it isn't used in this package.
