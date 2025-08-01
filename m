From: "quantenzitrone" <quantenzitrone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] x{prop,refresh}: 1.2.7 -> 1.2.8 (only xprop) && refactor and migrate to pkgs/by-name from xorg namespace
Date: Fri, 01 Aug 2025 10:54:23 +0000
Message-ID: <415155.c3144159554@nixpkgs.nixlore.dev>
In-Reply-To: <415155@nixpkgs.nixlore.dev>
References: <415155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415155#issuecomment-3144159554
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ok cherry-picked the commit on unstable and ran the following rudimentary checks again:

- build it
- checked it with nix-check-deps and nixpgks-hammer
- ran the updatescript

so all should be working
