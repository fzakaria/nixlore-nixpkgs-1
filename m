From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libeufin: 0.13.0 -> 0.14.8
Date: Mon, 28 Apr 2025 17:05:08 +0000
Message-ID: <396776.rc2064112981@nixpkgs.nixlore.dev>
In-Reply-To: <396776.patch.340aa6e84042@nixpkgs.nixlore.dev>
References: <396776@nixpkgs.nixlore.dev> <396776.patch.340aa6e84042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396776#discussion_r2064112981
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libeufin/package.nix b/pkgs/by-name/li/libeufin/package.nix
> @@ -16,12 +16,12 @@ let
>  in
>  stdenv.mkDerivation (finalAttrs: {
>    pname = "libeufin";
> -  version = "0.13.0";
> +  version = "0.14.8";
>  
>    src = fetchgit {

In `src.postFetch`, the `--short` flag should be removed, to ensure the output is reproducible.
