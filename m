From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/picom: refactor
Date: Wed, 23 Jul 2025 21:07:33 +0000
Message-ID: <391600.r3049037584@nixpkgs.nixlore.dev>
In-Reply-To: <391600@nixpkgs.nixlore.dev>
References: <391600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391600#pullrequestreview-3049037584
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I'm having a hard time reviewing these changes. Can you please start again

1. without removing or changing the implementation (`picom.settings = mkDefaultAttrs { ... }`) of the top-level options, so we don't have any breaking changes

2. using `nix-shell --run treefmt` to format the file, so the diff is readable
