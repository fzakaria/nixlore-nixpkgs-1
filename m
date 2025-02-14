From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] displaylink: 6.0.0-24 -> 6.1.0-17
Date: Fri, 14 Feb 2025 21:04:17 +0000
Message-ID: <382077.rc1956715239@nixpkgs.nixlore.dev>
In-Reply-To: <382077.rc1956344952@nixpkgs.nixlore.dev>
References: <382077@nixpkgs.nixlore.dev> <382077.rc1956344952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382077#discussion_r1956715239
X-GitHub-Login: drupol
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

I dont know if `requiredFile` works with `sha256`. Try it and let us know?
