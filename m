From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] uboot: 2024.10 -> 2025.01
Date: Mon, 24 Feb 2025 08:27:58 +0000
Message-ID: <374482.c2677717876@nixpkgs.nixlore.dev>
In-Reply-To: <374482@nixpkgs.nixlore.dev>
References: <374482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374482#issuecomment-2677717876
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like the u-boot bump already happened in https://github.com/NixOS/nixpkgs/commit/60174a6bfe05fba27493e6509d10ebb29d751352

Unsure if we need the nixfmt commit, we can probably include it, when we need to change u-boot again.

Since there is unclear consensus about having a patch for armv6 build support, maybe just upstream the build patch @lopsided98 (https://github.com/NixOS/nixpkgs/pull/374482#issuecomment-2608666553)

So closing this for now, please re-open if you those changes in anyway.
