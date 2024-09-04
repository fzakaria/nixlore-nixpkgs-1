From: "Frontear" <Frontear@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] `nix-direnv`: 3.0.5 -> 3.0.6
Date: Wed, 04 Sep 2024 17:28:44 +0000
Message-ID: <339358.c2329618848@nixpkgs.nixlore.dev>
In-Reply-To: <339358@nixpkgs.nixlore.dev>
References: <339358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339358#issuecomment-2329618848
X-GitHub-Login: Frontear
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This breaks the direnv nixos module, because the module uses `.override { nix = config.nix.package }`. I think it would be nice to add a fix for the module within this PR too.

https://github.com/NixOS/nixpkgs/blob/b130d400f0de932d0fd30a968bcd8a170c618270/nixos/modules/programs/direnv.nix#L64
