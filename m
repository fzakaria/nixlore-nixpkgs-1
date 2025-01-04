From: "ryand56" <ryand56@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] shadps4: 0.4.0-unstable-2024-12-23 > 0.5.0-unstable-2025-01-02
Date: Sat, 04 Jan 2025 09:20:58 +0000
Message-ID: <369750.rc1902913325@nixpkgs.nixlore.dev>
In-Reply-To: <369750.patch.676d6e036432@nixpkgs.nixlore.dev>
References: <369750@nixpkgs.nixlore.dev> <369750.patch.676d6e036432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369750#discussion_r1902913325
X-GitHub-Login: ryand56
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sh/shadps4/package.nix b/pkgs/by-name/sh/shadps4/package.nix
> @@ -35,15 +35,15 @@
>    unstableGitUpdater,
>  }:
>  
> -stdenv.mkDerivation (finalAttrs: {
> +stdenv.mkDerivation (finalAttrs: rec {
>    pname = "shadps4";
> -  version = "0.4.0-unstable-2024-12-23";
> +  version = "Pre-release-shadPS4-2025-01-02-345d556";

I think this should follow the old formatting for unstable releases. And this is still 0.5.0 but an unstable, untagged release
