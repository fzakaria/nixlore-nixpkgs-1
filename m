From: "anoadragon453" <anoadragon453@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sillytavern: init at 1.11.5
Date: Wed, 28 Feb 2024 13:27:49 +0000
Message-ID: <287908.rc1505964848@nixpkgs.nixlore.dev>
In-Reply-To: <287908.patch.3f57efd27607@nixpkgs.nixlore.dev>
References: <287908@nixpkgs.nixlore.dev> <287908.patch.3f57efd27607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287908#discussion_r1505964848
X-GitHub-Login: anoadragon453
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/si/sillytavern/package.nix b/pkgs/by-name/si/sillytavern/package.nix
> @@ -0,0 +1,123 @@
> [...]
> +, buildNpmPackage
> +, fetchFromGitHub
> +, makeWrapper
> +, pkgs
> +}:
> +
> +let
> +wrapperScript = pkgs.writeShellScriptBin "sillytavern-wrapper" ''

I'd like to go through the contents of this wrapper script in more detail before signing off on this PR. I will do so soon when I have a bit more time to dig into it.

Edit: it seems overly complex, but appears to work.
