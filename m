From: "antonmosich" <antonmosich@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] julia_111{,-bin}: 1.11.5 -> 1.11.6
Date: Sat, 19 Jul 2025 21:29:25 +0000
Message-ID: <424505.c3092582047@nixpkgs.nixlore.dev>
In-Reply-To: <424505@nixpkgs.nixlore.dev>
References: <424505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424505#issuecomment-3092582047
X-GitHub-Login: antonmosich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This broke `julia` as far as I can tell. `nix-build -A julia` fails for me at least.
