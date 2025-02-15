From: "TheColorman" <TheColorman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] displaylink: 6.0.0-24 -> 6.1.0-17
Date: Sat, 15 Feb 2025 15:15:39 +0000
Message-ID: <382077.rc1957135817@nixpkgs.nixlore.dev>
In-Reply-To: <382077.rc1956344952@nixpkgs.nixlore.dev>
References: <382077@nixpkgs.nixlore.dev> <382077.rc1956344952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382077#discussion_r1957135817
X-GitHub-Login: TheColorman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/displaylink/default.nix b/pkgs/os-specific/linux/displaylink/default.nix
> @@ -28,28 +28,28 @@ let
> [...]
> -  version = "6.0.0-24";
> +  version = "6.1.0-17";
>  
>    src = requireFile rec {
> -    name = "displaylink-600.zip";
> -    sha256 = "1ixrklwk67w25cy77n7l0pq6j9i4bp4lkdr30kp1jsmyz8daaypw";
> +    name = "displaylink-610.zip";
> +    sha256 = "sha256-RJgVrX+Y8Nvz106Xh+W9N9uRLC2VO00fBJeS8vs7fKw=";

Decided to just go for it ¯\\\_(ツ)_/¯
