From: "lf-" <lf-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] knot-dns: 3.3.3 -> 3.3.4
Date: Thu, 25 Jan 2024 19:20:20 +0000
Message-ID: <283442.c1910835077@nixpkgs.nixlore.dev>
In-Reply-To: <283442@nixpkgs.nixlore.dev>
References: <283442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283442#issuecomment-1910835077
X-GitHub-Login: lf-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `nixosTests.kea` was broken by PR #258680 https://hydra.nixos.org/build/247114488

fixed in https://github.com/NixOS/nixpkgs/pull/282795 but we are reverting the regressing commits on master to have another go. sorry about the inconvenience.
