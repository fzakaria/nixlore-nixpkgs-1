From: "chayleaf" <chayleaf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/25] gradle: add setup hook
Date: Fri, 12 Jul 2024 11:25:53 +0000
Message-ID: <272380.c2225369340@nixpkgs.nixlore.dev>
In-Reply-To: <272380@nixpkgs.nixlore.dev>
References: <272380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272380#issuecomment-2225369340
X-GitHub-Login: chayleaf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ma1sd got removed from nixpkgs, dropped the commit. There are no blockers for merge, and I haven't seen any feedback in a while. I plan to convert compress-deps-json.py to nix later so it can reuse code with fetch-deps.nix and add tests for the functions (like lib/tests), but I want to do that in a follow-up PR
