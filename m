From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] edmarketconnector: init at 5.13.1
Date: Mon, 14 Apr 2025 19:39:06 +0000
Message-ID: <386646.rc2042822633@nixpkgs.nixlore.dev>
In-Reply-To: <386646.patch.9d1654b9816a@nixpkgs.nixlore.dev>
References: <386646@nixpkgs.nixlore.dev> <386646.patch.9d1654b9816a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386646#discussion_r2042822633
X-GitHub-Login: Scrumplex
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

Any reason we need python3Full? If so, please document it here using a comment.
