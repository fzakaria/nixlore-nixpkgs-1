From: "savyajha" <savyajha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firefly-iii: 6.2.16 -> 6.2.17
Date: Fri, 13 Jun 2025 04:23:06 +0000
Message-ID: <415841.c2968983156@nixpkgs.nixlore.dev>
In-Reply-To: <415841@nixpkgs.nixlore.dev>
References: <415841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415841#issuecomment-2968983156
X-GitHub-Login: savyajha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is extremely strange: `nix-update` pulled in the wrong hashes here, and until I built the test, the package built just fine at my end.
