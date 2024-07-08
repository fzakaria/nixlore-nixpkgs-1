From: "Luflosi" <Luflosi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] darling-dmg: 1.0.4+git20200427 -> 1.0.4-unstable-2023-07-26
Date: Mon, 08 Jul 2024 08:55:35 +0000
Message-ID: <323877.c2213429423@nixpkgs.nixlore.dev>
In-Reply-To: <323877@nixpkgs.nixlore.dev>
References: <323877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323877#issuecomment-2213429423
X-GitHub-Login: Luflosi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I executed nixpkgs-review again and it did not show darling at all. I also executed `nix-store -qR $(nix-instantiate -A darling-dmg)`, which does not show darling as well. So I have no clue what you mean.
