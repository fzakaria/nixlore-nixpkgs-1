From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rinf_cli: init at 8.8.1
Date: Mon, 01 Sep 2025 14:37:24 +0000
Message-ID: <413223.rc2314133692@nixpkgs.nixlore.dev>
In-Reply-To: <413223.rc2314117921@nixpkgs.nixlore.dev>
References: <413223@nixpkgs.nixlore.dev> <413223.rc2314117921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413223#discussion_r2314133692
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ri/rinf_cli/package.nix b/pkgs/by-name/ri/rinf_cli/package.nix
> @@ -0,0 +1,24 @@
> [...]
> +  rustPlatform,
> +  fetchCrate,
> +}:
> +rustPlatform.buildRustPackage (finalAttrs: {
> +  pname = "rinf_cli";
> +  version = "8.7.2";
> +
> +  src = fetchCrate {

Nevermind, missed https://github.com/cunarist/rinf/pull/640. Let's wait a bit for a reply.
