From: "arjan-s" <arjan-s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python313Packages.qtile: 0.29.0 -> 0.31.0 and python313Packages.qtile-extras: 0.29.0 -> 0.31.0
Date: Wed, 04 Jun 2025 09:06:40 +0000
Message-ID: <371737.c2939228995@nixpkgs.nixlore.dev>
In-Reply-To: <371737@nixpkgs.nixlore.dev>
References: <371737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371737#issuecomment-2939228995
X-GitHub-Login: arjan-s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Ah this still breaks xwayland on qtile with wayland. Can we revert again? Or do we just live with broken xwayland on wayland? :D

It doesn't break anymore, because https://github.com/NixOS/nixpkgs/pull/405573 was merged before this PR. I've tested it successfully myself before un-drafting this PR.
