From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] usbkvm: 0.1.0 -> 0.2.0
Date: Mon, 06 Jan 2025 02:51:50 +0000
Message-ID: <371137.rc1903573365@nixpkgs.nixlore.dev>
In-Reply-To: <371137.patch.b7c362f87cf0@nixpkgs.nixlore.dev>
References: <371137@nixpkgs.nixlore.dev> <371137.patch.b7c362f87cf0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371137#discussion_r1903573365
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/us/usbkvm/package.nix b/pkgs/by-name/us/usbkvm/package.nix
> @@ -11,15 +11,16 @@
> [...]
>    wrapGAppsHook3,
>  }:
>  
>  let
> -  version = "0.1.0";
> +  version = "0.2.0";
>  
>    src = fetchzip {

why not use fetchFromGitHub?
