From: "siriobalmelli" <siriobalmelli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] foundationdb: make operational on nixos
Date: Tue, 08 Apr 2025 20:34:02 +0000
Message-ID: <379091.rc2033979294@nixpkgs.nixlore.dev>
In-Reply-To: <379091.rc2020098005@nixpkgs.nixlore.dev>
References: <379091@nixpkgs.nixlore.dev> <379091.rc2020098005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379091#discussion_r2033979294
X-GitHub-Login: siriobalmelli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
> @@ -439,6 +439,7 @@ in {
>    fontconfig-default-fonts = handleTest ./fontconfig-default-fonts.nix {};
>    forgejo = handleTest ./forgejo.nix { forgejoPackage = pkgs.forgejo; };
>    forgejo-lts = handleTest ./forgejo.nix { forgejoPackage = pkgs.forgejo-lts; };
> +  foundationdb = handleTest ./foundationdb.nix {};

Done. Unable to run and verify at the moment, but anyways until we fix the underlying foundationdb coredump issue it's a moot point.
