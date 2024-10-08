From: "zimeg" <zimeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kamp: init at 0.2.1
Date: Tue, 08 Oct 2024 13:54:21 +0000
Message-ID: <347089.rc1791926280@nixpkgs.nixlore.dev>
In-Reply-To: <347089.rc1790395318@nixpkgs.nixlore.dev>
References: <347089@nixpkgs.nixlore.dev> <347089.rc1790395318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347089#discussion_r1791926280
X-GitHub-Login: zimeg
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

Thank you for looking at this! I am confusing `buildRustPackage` with `mkDerivation` and think the error is expected and my comment can be ignored - you're correct that other rust packages use `rec` without problem 👏
