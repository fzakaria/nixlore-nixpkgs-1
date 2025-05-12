From: "sarcasticadmin" <sarcasticadmin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] direwolf: refactor; direwolf-unstable: init at 1.7-unstable-2025-04-29
Date: Mon, 12 May 2025 22:01:36 +0000
Message-ID: <406106.rc2085600326@nixpkgs.nixlore.dev>
In-Reply-To: <406106.rc2083446583@nixpkgs.nixlore.dev>
References: <406106@nixpkgs.nixlore.dev> <406106.rc2083446583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406106#discussion_r2085600326
X-GitHub-Login: sarcasticadmin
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

see: https://github.com/NixOS/nixpkgs/pull/406106#issuecomment-2874299171
