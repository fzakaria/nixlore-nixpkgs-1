From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fetchCargoVendor: git workspace member with source outside of it vendors incorrectly
Date: Wed, 02 Jul 2025 20:17:53 +0000
Message-ID: <421657.c3029206869@nixpkgs.nixlore.dev>
In-Reply-To: <421657@nixpkgs.nixlore.dev>
References: <421657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/421657#issuecomment-3029206869
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can't even get a working vendor directory with `cargo vendor`: https://github.com/dtomvan/rust_workspace_inheritance_test/blob/af148762fc6feff36e6a511b78e518b080b4e657/flake.nix#L44 when I build that, I still get an incomplete `result/avian2d-0.2.0`... Could this even be a cargo bug?
