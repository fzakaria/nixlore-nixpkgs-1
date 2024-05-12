From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clementine: unstable-2022-04-11 -> 1.4.rc2-unstable-2024-05-12
Date: Sun, 12 May 2024 21:58:17 +0000
Message-ID: <310821.rc1597722709@nixpkgs.nixlore.dev>
In-Reply-To: <310821.patch.5ca93445d815@nixpkgs.nixlore.dev>
References: <310821@nixpkgs.nixlore.dev> <310821.patch.5ca93445d815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310821#discussion_r1597722709
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/clementine/default.nix b/pkgs/applications/audio/clementine/default.nix
> @@ -118,6 +121,7 @@ in mkDerivation {
>    '';
>  
>    cmakeFlags = [
> +	  "-DFORCE_GIT_REVISION=1.3.1"

```suggestion
    "-DFORCE_GIT_REVISION=1.3.1"
```
