From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] follow: 0.2.0-beta.2 -> 0.3.7
Date: Tue, 11 Mar 2025 23:44:05 +0000
Message-ID: <383051.rc1990307439@nixpkgs.nixlore.dev>
In-Reply-To: <383051.rc1978396470@nixpkgs.nixlore.dev>
References: <383051@nixpkgs.nixlore.dev> <383051.rc1978396470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383051#discussion_r1990307439
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fo/follow/package.nix b/pkgs/by-name/fo/follow/package.nix
> @@ -30,19 +30,18 @@ stdenv.mkDerivation rec {
> [...]
>  
>    env = {
>      ELECTRON_SKIP_BINARY_DOWNLOAD = "1";
>  
>      # This environment variables inject the production Vite config at build time.
>      # Copy from:
> -    # 1. https://github.com/RSSNext/Follow/blob/v0.2.0-beta.2/.github/workflows/build.yml#L18
> +    # 1. https://github.com/RSSNext/Follow/blob/v0.3.7/.github/workflows/build.yml#L18

I went through the git log, this is the initial url:

https://github.com/RSSNext/Follow/blob/0745ac07dd2a4a34e4251c034678ace15c302697/.github/workflows/build.yml#L18

vs proposed

https://github.com/RSSNext/Follow/blob/v0.3.7/.github/workflows/build.yml#L18

of note is which line is highlighted
