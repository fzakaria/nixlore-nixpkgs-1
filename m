From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kak-tree-sitter: init at 1.1.2
Date: Wed, 28 Aug 2024 01:33:11 +0000
Message-ID: <333951.rc1733756773@nixpkgs.nixlore.dev>
In-Reply-To: <333951.rc1728173869@nixpkgs.nixlore.dev>
References: <333951@nixpkgs.nixlore.dev> <333951.rc1728173869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333951#discussion_r1733756773
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ka/kak-tree-sitter-unwrapped/package.nix b/pkgs/by-name/ka/kak-tree-sitter-unwrapped/package.nix
> @@ -0,0 +1,35 @@
> [...]
> +  };
> +
> +  cargoHash = "sha256-v0DNcWPoHdquOlyPoPLoFulz66yCPR1W1Z3uuTjli5k=";
> +
> +  passthru = {
> +    updateScript = nix-update-script { };
> +    tests.version = testers.testVersion { package = kak-tree-sitter-unwrapped; };
> +  };

On the other hand, I think it is still interesting to write the wrapper in the passthru.
