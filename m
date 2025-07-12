From: "TheRealGramdalf" <TheRealGramdalf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/traefik: Update and revamp module
Date: Sat, 12 Jul 2025 20:13:33 +0000
Message-ID: <363074.c3066016519@nixpkgs.nixlore.dev>
In-Reply-To: <363074@nixpkgs.nixlore.dev>
References: <363074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363074#issuecomment-3066016519
X-GitHub-Login: TheRealGramdalf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Just a thought from a nixos n00b.  `extraFiles` at the root doesn't seem right to me since it's part of the dynamic config.  Also the name is odd, maybe it fits into the standard though.

Good point, I'll take a look at that. It can be kinda hard to keep track of what options end up where, so thanks for pointing that out

> P.S. in the section "And when defining an extraFile" it says `services.cone` when I think you mean `services.traefik`.

Good catch! `services.cone` is what I'm using in my personal config for testing, so it doesn't overlap with the upstream traefik module. Must have missed that with the find and replace.
