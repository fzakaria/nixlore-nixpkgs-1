From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bemoji: 0.4.0 -> 0.4.0-unstable-2024-04-28
Date: Fri, 02 May 2025 04:34:48 +0000
Message-ID: <402578.rc2071082057@nixpkgs.nixlore.dev>
In-Reply-To: <402578.patch.801d3928a76d@nixpkgs.nixlore.dev>
References: <402578@nixpkgs.nixlore.dev> <402578.patch.801d3928a76d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402578#discussion_r2071082057
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/be/bemoji/package.nix b/pkgs/by-name/be/bemoji/package.nix
> @@ -3,16 +3,15 @@
> [...]
>    fetchFromGitHub,
>  }:
> -
> -stdenvNoCC.mkDerivation rec {
> +stdenvNoCC.mkDerivation {
>    pname = "bemoji";
> -  version = "0.4.0";
> +  version = "unstable-2024-04-28";

```suggestion
  version = "0.4.0-unstable-2024-04-28";
```
