From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] yt-dlp: move to by-name, add curl impersonation support
Date: Mon, 22 Jul 2024 12:20:24 +0000
Message-ID: <329015.rc1686458793@nixpkgs.nixlore.dev>
In-Reply-To: <329015.patch.9f13d0bce28f@nixpkgs.nixlore.dev>
References: <329015@nixpkgs.nixlore.dev> <329015.patch.9f13d0bce28f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329015#discussion_r1686458793
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/yt/yt-dlp/package.nix b/pkgs/by-name/yt/yt-dlp/package.nix
> @@ -32,6 +32,7 @@ python3Packages.buildPythonApplication rec {
>    dependencies = with python3Packages; [
>      brotli
>      certifi
> +    curl-cffi

Since this is like 8MB (if cffi is already a dependency elsewhere, which it probably is, then it is only 4MB) it is probably fine to have by default
