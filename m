From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jellyseerr: 2.1.0 -> 2.2.3
Date: Mon, 06 Jan 2025 02:35:14 +0000
Message-ID: <371028.rc1903526325@nixpkgs.nixlore.dev>
In-Reply-To: <371028.patch.36759ee1de55@nixpkgs.nixlore.dev>
References: <371028@nixpkgs.nixlore.dev> <371028.patch.36759ee1de55@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371028#discussion_r1903526325
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/je/jellyseerr/package.nix b/pkgs/by-name/je/jellyseerr/package.nix
> @@ -16,18 +16,18 @@ let
> [...]
>    pname = "jellyseerr";
> -  version = "2.1.0";
> +  version = "2.2.3";
>  
>    src = fetchFromGitHub {
>      owner = "Fallenbagel";
>      repo = "jellyseerr";
>      rev = "v${version}";

rev -> tag
