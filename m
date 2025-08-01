From: "quantenzitrone" <quantenzitrone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] x{cmsdb,driinfo,lsatoms,lsclientx,lsfonts,modmap}: refactor and migrate to pkgs/by-name from xorg namespace; xdriinfo: 1.0.7 -> 1.0.8
Date: Fri, 01 Aug 2025 10:52:27 +0000
Message-ID: <415148.c3144154291@nixpkgs.nixlore.dev>
In-Reply-To: <415148@nixpkgs.nixlore.dev>
References: <415148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415148#issuecomment-3144154291
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ok cherry-picked all commits on unstable and:
- ran the updatescript (found out xdriinfo has an update)
- build them again
- checked them with nix-check-deps and nixpgks-hammer
- ran the test if it had one

so all should be working
