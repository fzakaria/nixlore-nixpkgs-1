From: "rorosen" <rorosen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zeekstd: init at 0.2.2
Date: Sun, 16 Mar 2025 17:38:02 +0000
Message-ID: <387636.rc1997668896@nixpkgs.nixlore.dev>
In-Reply-To: <387636.rc1997660490@nixpkgs.nixlore.dev>
References: <387636@nixpkgs.nixlore.dev> <387636.rc1997660490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387636#discussion_r1997668896
X-GitHub-Login: rorosen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ze/zeekstd/package.nix b/pkgs/by-name/ze/zeekstd/package.nix
> @@ -0,0 +1,32 @@
> [...]
> +  fetchFromGitHub,
> +  lib,
> +  rustPlatform,
> +}:
> +let
> +  version = "0.2.2";
> +in
> +rustPlatform.buildRustPackage {

Thanks, that's better
