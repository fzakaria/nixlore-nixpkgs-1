From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ory: 0.3.4 -> v1.1.0
Date: Sat, 31 May 2025 02:39:56 +0000
Message-ID: <403778.rc2117086625@nixpkgs.nixlore.dev>
In-Reply-To: <403778.patch.d48a686443ea@nixpkgs.nixlore.dev>
References: <403778@nixpkgs.nixlore.dev> <403778.patch.d48a686443ea@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403778#discussion_r2117086625
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/or/ory/package.nix b/pkgs/by-name/or/ory/package.nix
> @@ -3,32 +3,38 @@
> [...]
> +  versionCheckHook,
>  }:
>  
> -buildGoModule rec {
> +buildGoModule (finalAttrs: {
>    pname = "ory";
> -  version = "0.3.4";
> +  version = "v1.1.0";

i would _really_ like to avoid the v prefix
