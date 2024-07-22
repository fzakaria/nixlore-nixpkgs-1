From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kondo: install shell completion
Date: Mon, 22 Jul 2024 12:08:26 +0000
Message-ID: <328729.r2191398103@nixpkgs.nixlore.dev>
In-Reply-To: <328729@nixpkgs.nixlore.dev>
References: <328729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328729#pullrequestreview-2191398103
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Tested build with `nix build .#kondo` and `nix build .#pkgsCross.aarch64-multiplatform.kondo` from `x86_64-linux`.

Reviewed-by: SFrijters <SFrijters@users.noreply.github.com>
