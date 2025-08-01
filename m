From: "quantenzitrone" <quantenzitrone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xw{info,ud}: refactor and migrate to pkgs/by-name from xorg namespace
Date: Fri, 01 Aug 2025 10:55:51 +0000
Message-ID: <415160.c3144163480@nixpkgs.nixlore.dev>
In-Reply-To: <415160@nixpkgs.nixlore.dev>
References: <415160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415160#issuecomment-3144163480
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ok cherry-picked the commit on unstable and ran the following rudimentary checks again:

- build it
- checked it with nix-check-deps and nixpgks-hammer
- ran the updatescript

so all should be working
