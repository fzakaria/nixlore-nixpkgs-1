From: "nukdokplex" <nukdokplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] age-plugin-openpgp-card: init at 0.1.1
Date: Wed, 13 Aug 2025 07:34:23 +0000
Message-ID: <417923.rc2272348207@nixpkgs.nixlore.dev>
In-Reply-To: <417923.rc2271546508@nixpkgs.nixlore.dev>
References: <417923@nixpkgs.nixlore.dev> <417923.rc2271546508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417923#discussion_r2272348207
X-GitHub-Login: nukdokplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ag/age-plugin-openpgp-card/package.nix b/pkgs/by-name/ag/age-plugin-openpgp-card/package.nix
> @@ -0,0 +1,43 @@
> [...]
> +  lib,
> +  fetchFromGitHub,
> +
> +  rustPlatform,
> +
> +  pcsclite,
> +  pkg-config,
> +  ...

any motivation on this?
