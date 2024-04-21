From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/manual: apply `documentation.nixos.options.warningsAreErrors` to nix eval as well
Date: Sun, 21 Apr 2024 16:22:17 +0000
Message-ID: <305767.r2013475660@nixpkgs.nixlore.dev>
In-Reply-To: <305767@nixpkgs.nixlore.dev>
References: <305767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305767#pullrequestreview-2013475660
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

looks fine, assuming CI will pass. (bit funky though that nixpkgs uses `NIX_` env vars to configure how its lib behaves. confusing choice.)

Reviewed-by: pennae <pennae@users.noreply.github.com>
