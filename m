From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libeufin: 0.13.0 -> 0.14.8
Date: Tue, 29 Apr 2025 09:06:43 +0000
Message-ID: <396776.rc2065856161@nixpkgs.nixlore.dev>
In-Reply-To: <396776.rc2064112981@nixpkgs.nixlore.dev>
References: <396776@nixpkgs.nixlore.dev> <396776.rc2064112981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396776#discussion_r2065856161
X-GitHub-Login: eljamm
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

Or even better, turns out we can remove the whole thing and the version will still be correct even with a fake `HEAD.txt` file.
