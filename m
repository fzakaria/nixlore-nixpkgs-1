From: "wineee" <wineee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libsForQt5.quickflux: init at 1.1-unstable-2020-11-10
Date: Mon, 05 Feb 2024 02:10:13 +0000
Message-ID: <285553.rc1477576997@nixpkgs.nixlore.dev>
In-Reply-To: <285553.patch.cb77c77f5a76@nixpkgs.nixlore.dev>
References: <285553@nixpkgs.nixlore.dev> <285553.patch.cb77c77f5a76@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285553#discussion_r1477576997
X-GitHub-Login: wineee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/quickflux/default.nix b/pkgs/development/libraries/quickflux/default.nix
> @@ -0,0 +1,64 @@
> [...]
> +}:
> +
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "quickflux";
> +  version = "1.1-unstable-2020-11-10";
> +
> +  src = fetchFromGitHub {
> +   owner = "benlau";

```suggestion
    owner = "benlau";
```
