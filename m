From: "liberodark" <liberodark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] orca-slicer v2.2.0-unstable-2025-01-06 -> v2.2.0-unstable-2025-01-23
Date: Thu, 23 Jan 2025 10:59:18 +0000
Message-ID: <375802.rc1926786326@nixpkgs.nixlore.dev>
In-Reply-To: <375802.rc1926678901@nixpkgs.nixlore.dev>
References: <375802@nixpkgs.nixlore.dev> <375802.rc1926678901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375802#discussion_r1926786326
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/or/orca-slicer/package.nix b/pkgs/by-name/or/orca-slicer/package.nix
> @@ -56,13 +56,13 @@ let
> [...]
>  
>    src = fetchFromGitHub {
>      owner = "SoftFever";
>      repo = "OrcaSlicer";
> -    rev = "99a0facfb3a5c9b4e661e536825c08393053cb53";
> -    hash = "sha256-XWM04Vx65q+Vc+s3YLucS63IhGVw8ODhL2m+47nZKs8=";
> +    rev = "1b1288c4353afca44edee323061bdd5c87fcafb9";
> +    hash = "";

Yes, it was done on purpose.
