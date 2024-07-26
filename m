From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] fava: 1.27.3 -> 1.28
Date: Fri, 26 Jul 2024 01:10:44 +0000
Message-ID: <330043.r2200710045@nixpkgs.nixlore.dev>
In-Reply-To: <330043@nixpkgs.nixlore.dev>
References: <330043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330043#pullrequestreview-2200710045
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

1. Change `python3.pkgs` to `pythoh3Packages`, because of (eww) splicing: https://discourse.nixos.org/t/frustrations-about-splicing/49607
2. migrate to by-name
3. if needed, run the autoformatter
