From: "nikableh" <nikableh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libe-book: fix cross-compilation
Date: Mon, 23 Jun 2025 22:51:18 +0000
Message-ID: <419393.c2998193801@nixpkgs.nixlore.dev>
In-Reply-To: <419393@nixpkgs.nixlore.dev>
References: <419393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419393#issuecomment-2998193801
X-GitHub-Login: nikableh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `nix-build -A pkgsCross.aarch64-multiplatform.libe-book`

Don't tell me all this time I could have just used this short command instead of `-I` and `-E` :skull:

> Maybe consider adding `strictDeps = true;` to prevent regressions.

Am I tripping or is there nothing about this attribute in the [Nixpkgs Manual](https://nixos.org/manual/nixpkgs/stable/)? Where can I read more about this attribute?
