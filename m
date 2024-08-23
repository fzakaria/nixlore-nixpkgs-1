From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kak-tree-sitter: init at 1.1.2
Date: Fri, 23 Aug 2024 02:28:30 +0000
Message-ID: <333951.rc1728163710@nixpkgs.nixlore.dev>
In-Reply-To: <333951.patch.e81bb18a0f23@nixpkgs.nixlore.dev>
References: <333951@nixpkgs.nixlore.dev> <333951.patch.e81bb18a0f23@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333951#discussion_r1728163710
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

This is a matter of taste, but
What about making this the default `kak-tree-sitter` while the wrapped version is called `kak-tree-sitter-wrapped`?
