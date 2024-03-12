From: "anmonteiro" <anmonteiro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dune_3: 3.14.0 -> 3.14.2
Date: Tue, 12 Mar 2024 21:24:36 +0000
Message-ID: <295274.r1932675536@nixpkgs.nixlore.dev>
In-Reply-To: <295274@nixpkgs.nixlore.dev>
References: <295274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295274#pullrequestreview-1932675536
X-GitHub-Login: anmonteiro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

This version has a known regression (https://github.com/ocaml/dune/pull/10256) on 4.14 + pkgsCross.musl64. Should be upgraded to 3.14.2 instead
