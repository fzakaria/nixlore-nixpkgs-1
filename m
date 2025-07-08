From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] python3Packages.ruamel-yaml: some improvements
Date: Tue, 08 Jul 2025 20:22:20 +0000
Message-ID: <421313.c3050202988@nixpkgs.nixlore.dev>
In-Reply-To: <421313@nixpkgs.nixlore.dev>
References: <421313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421313#issuecomment-3050202988
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > IIUC, you would like to override hash, right? If so, you should inherit hash and use finalAttrs.hash elsewhere.
> > I made a minimal PR #423539 to address it.
> 
> It's sadly not as simple as you make it out to be. See my comment on your PR.

The issue is resolved after fixing an overlooked bare `hash` reference. It now passes `nixpkgs-review` with tests added. Please take another look.
