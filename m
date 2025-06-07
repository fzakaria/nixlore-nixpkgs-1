From: "evolutics" <evolutics@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodePackages.prettier-plugin-toml: drop
Date: Sat, 07 Jun 2025 13:41:29 +0000
Message-ID: <392478.c2952501703@nixpkgs.nixlore.dev>
In-Reply-To: <392478@nixpkgs.nixlore.dev>
References: <392478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392478#issuecomment-2952501703
X-GitHub-Login: evolutics
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If anyone is looking for an alternative and isn't tied to Prettier, then [Taplo](https://taplo.tamasfe.dev/) might be worth a try.

Taplo is included in Nixpkgs. It can be used directly with `taplo fmt` or indirectly via [`treefmt-nix`](https://github.com/numtide/treefmt-nix).

Under the hood, `prettier-plugin-toml` uses Taplo anyway, so this shouldn't change the TOML code formatting.
