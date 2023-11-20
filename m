From: "bbjubjub2494" <bbjubjub2494@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.clvm-rs: 0.1.19 -> 0.3.0
Date: Mon, 20 Nov 2023 12:29:03 +0000
Message-ID: <268608.c1818975373@nixpkgs.nixlore.dev>
In-Reply-To: <268608@nixpkgs.nixlore.dev>
References: <268608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268608#issuecomment-1818975373
X-GitHub-Login: bbjubjub2494
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The most promising way to fix chia would be to properly update it imho: #252913

It's also not good to be 3 major versions behind so I will probably make a PR to flag it as problematic if the other PR doesn't make it in 23.11
