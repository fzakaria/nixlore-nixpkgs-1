From: "jiriks74" <jiriks74@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] edmarketconnector: init at 5.13.1
Date: Tue, 15 Apr 2025 14:52:39 +0000
Message-ID: <386646.rc2044828333@nixpkgs.nixlore.dev>
In-Reply-To: <386646.rc2042822633@nixpkgs.nixlore.dev>
References: <386646@nixpkgs.nixlore.dev> <386646.rc2042822633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386646#discussion_r2044828333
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

639735248e5d136fb7a59c488df63034f9f363b8
