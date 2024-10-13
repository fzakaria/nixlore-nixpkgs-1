From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] odoo: fix tests and update to 18.0
Date: Sun, 13 Oct 2024 05:39:10 +0000
Message-ID: <346397.c2408832462@nixpkgs.nixlore.dev>
In-Reply-To: <346397@nixpkgs.nixlore.dev>
References: <346397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346397#issuecomment-2408832462
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried `nix-build -A pkgsCross.aarch64-multiplatform.odoo` on my x86_64-linux but can't do it with 16GB ram + 16GB swap.

Edit: works with ~30GB swap. nix-build command takes that much ram?
