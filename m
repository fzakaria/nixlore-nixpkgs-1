From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] sanitiseHeaderPathsHook: init
Date: Mon, 23 Jun 2025 17:45:59 +0000
Message-ID: <418819.rc2162141770@nixpkgs.nixlore.dev>
In-Reply-To: <418819.patch.17d4441a420f@nixpkgs.nixlore.dev>
References: <418819@nixpkgs.nixlore.dev> <418819.patch.17d4441a420f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418819#discussion_r2162141770
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fb/fbthrift/package.nix b/pkgs/by-name/fb/fbthrift/package.nix
> @@ -100,22 +100,10 @@ stdenv.mkDerivation (finalAttrs: {
>      ]
>      ++ lib.optionals stdenv.hostPlatform.isDarwin [
>        # Homebrew sets this, and the shared library build fails without
> -      # it. I don‘t know, either. It scares me.
> +      # it. I don’t know, either. It scares me.

Out of curiosity, how did you notice this?
