From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sdl3: add wayland -> opengl assertion and allow building for windows
Date: Tue, 11 Feb 2025 16:39:12 +0000
Message-ID: <379714.rc1951198550@nixpkgs.nixlore.dev>
In-Reply-To: <379714.rc1950287942@nixpkgs.nixlore.dev>
References: <379714@nixpkgs.nixlore.dev> <379714.rc1950287942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379714#discussion_r1951198550
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sd/sdl3/package.nix b/pkgs/by-name/sd/sdl3/package.nix
> @@ -51,6 +51,8 @@
>    x11Support ? !stdenv.hostPlatform.isAndroid && !stdenv.hostPlatform.isWindows,
>  }:
>  
> +assert waylandSupport -> openglSupport;

Fixed
