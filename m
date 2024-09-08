From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.qcodes-contrib-drivers: Disable Darwin-specific broken test
Date: Sun, 08 Sep 2024 23:45:39 +0000
Message-ID: <340573.c2336867464@nixpkgs.nixlore.dev>
In-Reply-To: <340573@nixpkgs.nixlore.dev>
References: <340573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340573#issuecomment-2336867464
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm, yeah, I don’t understand @drupol’s request there. I count 5505 `stdenv.isDarwin` vs. 31 `stdenvNoCC.isDarwin` in the tree, so the former is certainly dominant. It’s purely an evaluation‐time check, so it doesn’t affect anything about the actual build dependency graph.
