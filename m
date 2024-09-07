From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.cython: 3.0.10 -> 3.0.11
Date: Sat, 07 Sep 2024 00:33:25 +0000
Message-ID: <333075.c2334968965@nixpkgs.nixlore.dev>
In-Reply-To: <333075@nixpkgs.nixlore.dev>
References: <333075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333075#issuecomment-2334968965
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Cython is breaking pygame-ce.
I found this while I was rewriting SDL2 at https://github.com/NixOS/nixpkgs/pull/340077.

https://github.com/NixOS/nixpkgs/pull/340077/checks?check_run_id=29786525928
