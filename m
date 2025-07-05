From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.05] kdePackages: Gear 25.04.2 -> 25.04.3
Date: Sat, 05 Jul 2025 13:29:28 +0000
Message-ID: <422176.c3038941609@nixpkgs.nixlore.dev>
In-Reply-To: <422176@nixpkgs.nixlore.dev>
References: <422176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422176#issuecomment-3038941609
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That sounds like store corruption. Try `nix-store --verify --repair --check-contents`.
