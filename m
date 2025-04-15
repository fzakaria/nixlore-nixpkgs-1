From: "jiriks74" <jiriks74@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] edmarketconnector: init at 5.13.1
Date: Tue, 15 Apr 2025 04:59:31 +0000
Message-ID: <386646.rc2043600527@nixpkgs.nixlore.dev>
In-Reply-To: <386646.rc2042822633@nixpkgs.nixlore.dev>
References: <386646@nixpkgs.nixlore.dev> <386646.rc2042822633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386646#discussion_r2043600527
X-GitHub-Login: jiriks74
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ed/edmarketconnector/package.nix b/pkgs/by-name/ed/edmarketconnector/package.nix
> @@ -0,0 +1,65 @@
> [...]
> +  fetchFromGitHub,
> +  stdenv,
> +  python3Full,
> +  makeWrapper,
> +  makeDesktopItem,
> +}:
> +let
> +  pythonEnv = python3Full.buildEnv.override {

If I remember correctly it was because of issues with `tkinter`. I'll look into it again to be sure.
