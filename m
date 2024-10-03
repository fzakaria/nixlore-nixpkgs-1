From: "hummeltech" <hummeltech@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] SCons: Add patch for aarch64-darwin
Date: Thu, 03 Oct 2024 17:39:42 +0000
Message-ID: <346207.rc1786625164@nixpkgs.nixlore.dev>
In-Reply-To: <346207.rc1786590694@nixpkgs.nixlore.dev>
References: <346207@nixpkgs.nixlore.dev> <346207.rc1786590694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346207#discussion_r1786625164
X-GitHub-Login: hummeltech
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sc/scons/package.nix b/pkgs/by-name/sc/scons/package.nix
> @@ -14,6 +14,7 @@ python3Packages.buildPythonApplication rec {
>  
>    patches = [
>      ./env.patch
> +    ./etc_paths.d.patch

Good point!
