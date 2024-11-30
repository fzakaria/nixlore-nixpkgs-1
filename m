From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wget: modernize and use PCRE2 instead of PCRE1
Date: Sat, 30 Nov 2024 22:10:16 +0000
Message-ID: <360567.rc1864565784@nixpkgs.nixlore.dev>
In-Reply-To: <360567.patch.cfb090f14c79@nixpkgs.nixlore.dev>
References: <360567@nixpkgs.nixlore.dev> <360567.patch.cfb090f14c79@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360567#discussion_r1864565784
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wg/wget/package.nix b/pkgs/by-name/wg/wget/package.nix
> @@ -18,18 +36,36 @@ stdenv.mkDerivation rec {
> [...]
>    '';
>  
> -  nativeBuildInputs = [ gettext pkg-config perlPackages.perl lzip libiconv libintl nukeReferences ];
> -  buildInputs = [ libidn2 zlib pcre libuuid ]
> +  nativeBuildInputs = [
> +    gettext
> +    pkg-config
> +    perlPackages.perl

```suggestion
    perl
```
