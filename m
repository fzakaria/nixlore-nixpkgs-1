From: "vs49688" <vs49688@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openrussian-cli: fix build & misc cleanups
Date: Thu, 16 Nov 2023 14:22:40 +0000
Message-ID: <263916.c1814529839@nixpkgs.nixlore.dev>
In-Reply-To: <263916@nixpkgs.nixlore.dev>
References: <263916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263916#issuecomment-1814529839
X-GitHub-Login: vs49688
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Instead of bumping to an unstable version, could you apply [rhaberkorn/openrussian-cli@984e555](https://github.com/rhaberkorn/openrussian-cli/commit/984e555acbadbd1aed7df17ab53e2c586a2f8f68) as a patch? This is the only non-readme change anyway.


Done, and I applied a few other changes too - ran it through `nixpkgs-fmt` and converted to `pkgs/by-name`.

I'm just debugging the Darwin issue now, if I can't solve it, I'll mark it as broken.
