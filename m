From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] glslviewer: refactor
Date: Thu, 03 Apr 2025 18:13:51 +0000
Message-ID: <382417.rc2027518789@nixpkgs.nixlore.dev>
In-Reply-To: <382417.rc2027508680@nixpkgs.nixlore.dev>
References: <382417@nixpkgs.nixlore.dev> <382417.rc2027508680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382417#discussion_r2027518789
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/glslviewer/default.nix b/pkgs/development/tools/glslviewer/default.nix
> @@ -32,22 +26,24 @@ stdenv.mkDerivation rec {
> [...]
>    buildInputs = [
> -    libX11
> -    libXrandr
> -    libXinerama
> -    libXcursor
> -    libXi
> -    libXext
> -    libGLU

![image](https://github.com/user-attachments/assets/b9b907f6-97ea-405d-ac5a-ca1ccd257049)

It doesn't work if I set `WAYLAND_DISPLAY=`
