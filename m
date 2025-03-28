From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cantarell-fonts: update outputHash
Date: Fri, 28 Mar 2025 12:50:00 +0000
Message-ID: <393914.c2761278229@nixpkgs.nixlore.dev>
In-Reply-To: <393914@nixpkgs.nixlore.dev>
References: <393914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393914#issuecomment-2761278229
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @raboof please clarify what you mean. This package is not referenced in regreet's derivation. Is it a transitive dependency?

not in the package, but in the module AFAICS? https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/programs/regreet.nix#L95
