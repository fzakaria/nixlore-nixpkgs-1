From: "quantenzitrone" <quantenzitrone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] libx{v,fixes,render,cursor,randr}: refactor, migrate to pkgs/by-name and rename from xorg namespace
Date: Fri, 01 Aug 2025 10:35:43 +0000
Message-ID: <415049.c3144101087@nixpkgs.nixlore.dev>
In-Reply-To: <415049@nixpkgs.nixlore.dev>
References: <415049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415049#issuecomment-3144101087
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ok cherry-picked all commits on unstable and:
- build them again
- checked them with nix-check-deps and nixpgks-hammer
- ran the test if it had one
- ran the updatescript

so all should be working now
