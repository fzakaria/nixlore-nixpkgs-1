From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-24.05] gnucash: 5.6 -> 5.8
Date: Tue, 16 Jul 2024 15:18:49 +0000
Message-ID: <327459.c2231207461@nixpkgs.nixlore.dev>
In-Reply-To: <327459@nixpkgs.nixlore.dev>
References: <327459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327459#issuecomment-2231207461
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In my humble opinion and interpretation of current guidelines, backports are allowed until proven otherwise.

some are what I would call "mandatory", e.g. CVE/security patches.

others are recommended: major version updates

others are nice: minor and sub-minor version updates

the only ones very discouraged are those too disruptive.
