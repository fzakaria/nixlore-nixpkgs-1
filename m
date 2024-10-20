From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] journalist: 1.0.0-unstable-2024-06-15 -> 1.0.1
Date: Sun, 20 Oct 2024 06:53:38 +0000
Message-ID: <349921.rc1807673570@nixpkgs.nixlore.dev>
In-Reply-To: <349921.patch.c687c5fe4c5d@nixpkgs.nixlore.dev>
References: <349921@nixpkgs.nixlore.dev> <349921.patch.c687c5fe4c5d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349921#discussion_r1807673570
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/jo/journalist/package.nix b/pkgs/by-name/jo/journalist/package.nix
> @@ -7,28 +7,16 @@
> [...]
> +    hash = "sha256-3MnkndG2c4P3oprIRbzj26oAutEmAgsUx8mjlaDLrkI=";
>    };
>  
> -  overrideModAttrs = _oldAttrs: {
> -    patches = [
> -      # fix go.sum by adding missing module
> -      # see https://github.com/mrusme/journalist/pull/18
> -      (fetchpatch {

Remove from inputs.
