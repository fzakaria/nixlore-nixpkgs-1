From: "erikeah" <erikeah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kamp: init at 0.2.1
Date: Wed, 09 Oct 2024 05:44:48 +0000
Message-ID: <347089.rc1792877976@nixpkgs.nixlore.dev>
In-Reply-To: <347089.rc1790395318@nixpkgs.nixlore.dev>
References: <347089@nixpkgs.nixlore.dev> <347089.rc1790395318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347089#discussion_r1792877976
X-GitHub-Login: erikeah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/kamp/package.nix b/pkgs/tools/misc/kamp/package.nix
> @@ -0,0 +1,39 @@
> [...]
> +  rustPlatform,
> +  fetchFromGitHub,
> +  replaceVars,
> +  perl,
> +  stdenv,
> +}:
> +
> +rustPlatform.buildRustPackage rec {

Thanks both, I proceed to revolve this conversation.
