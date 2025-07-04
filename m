From: "applePrincess" <applePrincess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] chibi: pass out dir when calling make
Date: Fri, 04 Jul 2025 07:23:22 +0000
Message-ID: <422313.c3034806192@nixpkgs.nixlore.dev>
In-Reply-To: <422313@nixpkgs.nixlore.dev>
References: <422313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422313#issuecomment-3034806192
X-GitHub-Login: applePrincess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Both failed to build packages are already broken on hydra.
- akkuPackages.ufo-timer: https://hydra.nixos.org/build/300300752
- akkuPackages.xyz-modem: https://hydra.nixos.org/build/300300820

error does not change there and in this PR. so its not a regression. I might try to fix those but
without those "fix" I think this is ready.
