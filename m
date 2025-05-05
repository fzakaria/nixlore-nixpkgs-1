From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] git: fix building with llvm, disable more flaky tests
Date: Mon, 05 May 2025 14:32:54 +0000
Message-ID: <401884.rc2073572803@nixpkgs.nixlore.dev>
In-Reply-To: <401884.patch.95083051ec8c@nixpkgs.nixlore.dev>
References: <401884@nixpkgs.nixlore.dev> <401884.patch.95083051ec8c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401884#discussion_r2073572803
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/git/default.nix b/pkgs/applications/version-management/git/default.nix
> @@ -495,6 +496,10 @@ stdenv.mkDerivation (finalAttrs: {
>      + ''
>        # Flaky tests:
>        disable_test t6421-merge-partial-clone
> +      disable_test t1451-fsck-buffer
> +      disable_test t7504-commit-msg-hook
> +      disable_test t0027-auto-crlf
> +      disable_test t5319-multi-pack-index

nit: I would sort them alphabetically
