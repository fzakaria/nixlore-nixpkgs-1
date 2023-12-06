From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.z3-solver: rename from z3
Date: Wed, 06 Dec 2023 20:11:57 +0000
Message-ID: <271924.c1843617497@nixpkgs.nixlore.dev>
In-Reply-To: <271924@nixpkgs.nixlore.dev>
References: <271924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271924#issuecomment-1843617497
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In principle one could try to do a full Nixpkgs instantiation and a referrers-closure query for the Z3 derivation file…But that sounds both painful and memory-hungry.
