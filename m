From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kubeswitch: fix broken package; add nixos module
Date: Thu, 11 Apr 2024 22:37:04 +0000
Message-ID: <288162.c2050667996@nixpkgs.nixlore.dev>
In-Reply-To: <288162@nixpkgs.nixlore.dev>
References: <288162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288162#issuecomment-2050667996
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There are differences between `nixfmt`(legacy) and `nixfmt-rfc-style` (current). I think you have used `nixfmt`. Please use `nixfmt-rfc-style` for formatting instead.

Try:
> nix shell github:NixOS/nixpkgs#nixfmt-rfc-style
