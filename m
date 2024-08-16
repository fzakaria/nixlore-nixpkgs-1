From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kak-tree-sitter: init at 1.1.2
Date: Fri, 16 Aug 2024 16:36:56 +0000
Message-ID: <333951.rc1720071320@nixpkgs.nixlore.dev>
In-Reply-To: <333951.patch.e81bb18a0f23@nixpkgs.nixlore.dev>
References: <333951@nixpkgs.nixlore.dev> <333951.patch.e81bb18a0f23@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333951#discussion_r1720071320
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ka/kak-tree-sitter/package.nix b/pkgs/by-name/ka/kak-tree-sitter/package.nix
> @@ -0,0 +1,48 @@
> [...]
> +    hash = "sha256-wBWfSyR8LGtug/mCD0bJ4lbdN3trIA/03AnCxZoEOSA=";
> +  };
> +
> +  cargoHash = "sha256-OQPUWqJAts8DbFNSsC/CmMCbuZ9TVxRTR05O7oiodKI=";
> +
> +  nativeBuildInputs = [ makeWrapper ];
> +
> +  # Tree-Sitter grammars are C programs that need to be compiled

I know few to nothing about tree-sitter and lsp servers.
How does it work? 
Are C source files compiled when the editor starts, or something like that? Why can't these files be precompiled?
