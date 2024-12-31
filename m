From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] usage: 0.3.1 -> 1.7.4
Date: Tue, 31 Dec 2024 14:01:44 +0000
Message-ID: <369640.rc1900127357@nixpkgs.nixlore.dev>
In-Reply-To: <369640.patch.4dbb65b75875@nixpkgs.nixlore.dev>
References: <369640@nixpkgs.nixlore.dev> <369640.patch.4dbb65b75875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369640#discussion_r1900127357
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/us/usage/package.nix b/pkgs/by-name/us/usage/package.nix
> @@ -2,23 +2,29 @@
> [...]
> +  stdenv,
>    nix-update-script,
>    usage,
>    testers,
>  }:
>  
>  rustPlatform.buildRustPackage rec {
>    pname = "jdx";

change pname to usage
