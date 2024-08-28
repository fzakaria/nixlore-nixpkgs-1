From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kak-tree-sitter: init at 1.1.2
Date: Wed, 28 Aug 2024 01:29:44 +0000
Message-ID: <333951.rc1733754810@nixpkgs.nixlore.dev>
In-Reply-To: <333951.rc1728163710@nixpkgs.nixlore.dev>
References: <333951@nixpkgs.nixlore.dev> <333951.rc1728163710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333951#discussion_r1733754810
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ka/kak-tree-sitter-unwrapped/package.nix b/pkgs/by-name/ka/kak-tree-sitter-unwrapped/package.nix
> @@ -0,0 +1,35 @@
> [...]
> +  fetchFromSourcehut,
> +  nix-update-script,
> +  testers,
> +  kak-tree-sitter-unwrapped,
> +}:
> +
> +rustPlatform.buildRustPackage rec {
> +  pname = "kak-tree-sitter-unwrapped";

On the other hand the unwrapped version is more composable.
What if the programming environment I am using provides a C compiler upfront?
In this scenario tcc would be redundant.

But as I said it is a matter of taste, since both derivations are still available. I will not discuss this further.
