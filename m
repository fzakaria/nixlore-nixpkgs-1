From: "iosmanthus" <iosmanthus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] follow: 0.2.0-beta.2 -> 0.3.7
Date: Fri, 07 Mar 2025 04:53:46 +0000
Message-ID: <383051.rc1984446465@nixpkgs.nixlore.dev>
In-Reply-To: <383051.rc1978396470@nixpkgs.nixlore.dev>
References: <383051@nixpkgs.nixlore.dev> <383051.rc1978396470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383051#discussion_r1984446465
X-GitHub-Login: iosmanthus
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

> it seem the version find-replace clobbers this url, please update it to reflect the original location

It's the original location, the gh action might change between versions.
