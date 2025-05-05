From: "matteo-pacini" <matteo-pacini@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: claude-code: build failure as of `8ddddcd3`
Date: Mon, 05 May 2025 14:12:29 +0000
Message-ID: <404199.c2851144866@nixpkgs.nixlore.dev>
In-Reply-To: <404199@nixpkgs.nixlore.dev>
References: <404199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/404199#issuecomment-2851144866
X-GitHub-Login: matteo-pacini
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Checked out https://github.com/NixOS/nixpkgs/commit/8ddddcd3c03d276e8166faa7aabb66aea0ecf25f, and managed to get it to build by disabling the `sandbox` (which is set to `relaxed` on my `aarch64-darwin` system):

`nom-build -A claude-code --option sandbox false`
