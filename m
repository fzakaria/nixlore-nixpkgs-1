From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] various: extremely lightweight fixes to support FreeBSD build
Date: Wed, 05 Mar 2025 10:18:04 +0000
Message-ID: <387230.rc1981106529@nixpkgs.nixlore.dev>
In-Reply-To: <387230.patch.cfcdb0e1bd69@nixpkgs.nixlore.dev>
References: <387230@nixpkgs.nixlore.dev> <387230.patch.cfcdb0e1bd69@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387230#discussion_r1981106529
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libcamera/package.nix b/pkgs/by-name/li/libcamera/package.nix
> @@ -132,6 +132,7 @@ stdenv.mkDerivation rec {
>      changelog = "https://git.libcamera.org/libcamera/libcamera.git/tag/?h=${src.rev}";
>      license = licenses.lgpl2Plus;
>      maintainers = with maintainers; [ citadelcore ];
> +    platforms = platforms.linux;

:+1:
