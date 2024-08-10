From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libpkgconf: 2.2.0 -> 2.3.0
Date: Sat, 10 Aug 2024 02:45:12 +0000
Message-ID: <333294.c2278949990@nixpkgs.nixlore.dev>
In-Reply-To: <333294@nixpkgs.nixlore.dev>
References: <333294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333294#issuecomment-2278949990
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I did a quick test, and entangle is failing on Master.
It looks like a bug in entangle itself (I tried with both pkgconf and pkg-config; both point to different bugs).

Pinging @ShamrockLee as maintainer of `entangle`.
