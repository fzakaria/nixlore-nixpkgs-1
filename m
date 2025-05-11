From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] direwolf: refactor; direwolf-unstable: init at 1.7-unstable-2025-04-29
Date: Sun, 11 May 2025 08:05:34 +0000
Message-ID: <406106.rc2083446583@nixpkgs.nixlore.dev>
In-Reply-To: <406106.patch.d7fbda50e00b@nixpkgs.nixlore.dev>
References: <406106@nixpkgs.nixlore.dev> <406106.patch.d7fbda50e00b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406106#discussion_r2083446583
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/di/direwolf/package.nix b/pkgs/by-name/di/direwolf/package.nix
> @@ -5,25 +5,27 @@
>    cmake,
>    alsa-lib,
>    gpsd,
> -  gpsdSupport ? false,
> -  hamlib,
> +  gpsdSupport ? true,

This was changed from its previous value. For the current maintainers: is there a reason this was false by default?
