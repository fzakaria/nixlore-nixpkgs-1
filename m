From: "llakala" <llakala@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/bat: init bat module
Date: Sun, 17 Nov 2024 16:26:37 +0000
Message-ID: <350079.c2481352738@nixpkgs.nixlore.dev>
In-Reply-To: <350079@nixpkgs.nixlore.dev>
References: <350079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350079#issuecomment-2481352738
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For getting `extraConfig` to conform to RFC 42, referencing the [home-manager module](https://github.com/nix-community/home-manager/blob/2f23fa308a7c067e52dfcc30a0758f47043ec176/modules/programs/bat.nix#L9) may be helpful.
