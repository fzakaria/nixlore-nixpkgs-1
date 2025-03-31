From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gcc14: 14-20241116 -> 14.2.1.20250322
Date: Mon, 31 Mar 2025 20:49:43 +0000
Message-ID: <393857.c2767366975@nixpkgs.nixlore.dev>
In-Reply-To: <393857@nixpkgs.nixlore.dev>
References: <393857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393857#issuecomment-2767366975
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Do you know which test fails? And while at it can you check if it succeeds if you run in locally? Maybe something like `nix build -f. coreutils --rebuild`.
