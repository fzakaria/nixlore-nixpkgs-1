From: "quantenzitrone" <quantenzitrone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] {ico,lib{applewm,dmx,fontenc,fs}}: refactor and move to pkgs/by-name from xorg namespace
Date: Fri, 01 Aug 2025 10:33:32 +0000
Message-ID: <415036.c3144092819@nixpkgs.nixlore.dev>
In-Reply-To: <415036@nixpkgs.nixlore.dev>
References: <415036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415036#issuecomment-3144092819
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ok cherry-picked all commits on unstable and:
- build them again (except libapplewm because i don't have apple hardware or software)
- checked them with nix-check-deps and nixpgks-hammer
- ran the test if it had one
- ran the updatescript

so all should be working
