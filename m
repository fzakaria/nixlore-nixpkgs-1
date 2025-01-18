From: "llakala" <llakala@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vintagestory: 1.19.9 -> 1.20.0
Date: Sat, 18 Jan 2025 22:29:41 +0000
Message-ID: <374786.rc1921253717@nixpkgs.nixlore.dev>
In-Reply-To: <374786.patch.b2a497b826b3@nixpkgs.nixlore.dev>
References: <374786@nixpkgs.nixlore.dev> <374786.patch.b2a497b826b3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374786#discussion_r1921253717
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vi/vintagestory/package.nix b/pkgs/by-name/vi/vintagestory/package.nix
> @@ -21,11 +21,11 @@
>  
>  stdenv.mkDerivation rec {
>    pname = "vintagestory";
> -  version = "1.19.8";
> +  version = "1.20.0";

```suggestion
  version = "1.20.1";
```
Came out six hours ago with bug fixes. If we're bumping, might as well bump to the latest version.
