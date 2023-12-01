From: "ahoneybun" <ahoneybun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cosmic-edit: unstable-2023-11-02 -> unstable-2023-11-29
Date: Fri, 01 Dec 2023 15:23:32 +0000
Message-ID: <271454.rc1412243041@nixpkgs.nixlore.dev>
In-Reply-To: <271454.rc1412239482@nixpkgs.nixlore.dev>
References: <271454@nixpkgs.nixlore.dev> <271454.rc1412239482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271454#discussion_r1412243041
X-GitHub-Login: ahoneybun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/cosmic-edit/package.nix b/pkgs/by-name/co/cosmic-edit/package.nix
> @@ -0,0 +1,97 @@
> [...]
> +
> +rustPlatform.buildRustPackage rec {
> +  pname = "cosmic-edit";
> +  version = "unstable-2023-11-29";
> +
> +  src = fetchFromGitHub {
> +    owner = "pop-os";
> +    repo = "pname";

Ah it should just be pname:

https://github.com/NixOS/nixpkgs/pull/265091/files

Good catch.
