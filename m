From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] scripts/update: Set nix-update-script by default
Date: Sun, 07 Jul 2024 01:21:32 +0000
Message-ID: <325074.c2212153590@nixpkgs.nixlore.dev>
In-Reply-To: <325074@nixpkgs.nixlore.dev>
References: <325074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325074#issuecomment-2212153590
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As far as I see, https://github.com/nix-community/nixpkgs-update/blob/main/src/Update.hs does not indicate any intelligent updating for various language builders, it just tries to update src.
nix-update currently supports the rust, go, npm, composer, maven, and yarn builders, as well as fetchers for more obscure forges. I see no evidence nixpkgs-update is somehow "better for mass updates".
