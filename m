From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Make `npm`/`yarn` hooks not depend on `nix`
Date: Wed, 17 Apr 2024 14:25:22 +0000
Message-ID: <304779.c2061390616@nixpkgs.nixlore.dev>
In-Reply-To: <304779@nixpkgs.nixlore.dev>
References: <304779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/304779#issuecomment-2061390616
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually I wonder if we could remove the need to shell out to Nix by using something like <https://crates.io/crates/nix-nar> and calculating the recursive hash ourselves 👀
