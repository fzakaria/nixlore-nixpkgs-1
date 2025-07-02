From: "brianmcgillion" <brianmcgillion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kdePackages.breeze-icons: fix cross compilation
Date: Wed, 02 Jul 2025 14:56:35 +0000
Message-ID: <421756.c3028195942@nixpkgs.nixlore.dev>
In-Reply-To: <421756@nixpkgs.nixlore.dev>
References: <421756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421756#issuecomment-3028195942
X-GitHub-Login: brianmcgillion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nix build .#pkgsCross.aarch64-multiplatform.papirus-icon-theme` builds with this patch
