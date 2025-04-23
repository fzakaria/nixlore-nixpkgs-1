From: "illdefined" <illdefined@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nu_scripts: 0-unstable-2025-04-14 -> 0-unstable-2025-04-23
Date: Wed, 23 Apr 2025 14:05:29 +0000
Message-ID: <401058.rc2056140188@nixpkgs.nixlore.dev>
In-Reply-To: <401058.patch.0c98d7181458@nixpkgs.nixlore.dev>
References: <401058@nixpkgs.nixlore.dev> <401058.patch.0c98d7181458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401058#discussion_r2056140188
X-GitHub-Login: illdefined
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/nu/nu_scripts/package.nix b/pkgs/by-name/nu/nu_scripts/package.nix
> @@ -7,13 +7,13 @@
>  
>  stdenvNoCC.mkDerivation rec {

If `src.repo` is set literally, `rec` can just be dropped. Otherwise I’d suggest to use `finalAttrs`.

```suggestion
stdenvNoCC.mkDerivation {
```
