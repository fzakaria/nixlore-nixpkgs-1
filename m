From: "BlaiZephyr" <BlaiZephyr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] taterclient-ddnet: 9.0.0 -> 9.0.1
Date: Sat, 30 Nov 2024 20:32:06 +0000
Message-ID: <360538.rc1864480812@nixpkgs.nixlore.dev>
In-Reply-To: <360538.rc1864480240@nixpkgs.nixlore.dev>
References: <360538@nixpkgs.nixlore.dev> <360538.rc1864480240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360538#discussion_r1864480812
X-GitHub-Login: BlaiZephyr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ta/taterclient-ddnet/package.nix b/pkgs/by-name/ta/taterclient-ddnet/package.nix
> @@ -34,18 +34,18 @@ let
> [...]
> +  version = "9.0.1";
>  
>    src = fetchFromGitHub {
>      owner = "sjrc6";
>      repo = "taterclient-ddnet";
> -    rev = finalAttrs.version;
> -    hash = "sha256-2vWZ5RE65nJrKEtqD2/vK0RKnIK3mSYdlcS/OD9jFvw=";
> +    rev = "refs/tags/V${finalAttrs.version}";

![image](https://github.com/user-attachments/assets/6d307eea-4c33-413b-ba00-7cd567320b86)

that explains it

darn you tater!!!
