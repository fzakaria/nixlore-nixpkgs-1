From: "xworld21" <xworld21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: python312Packages.twisted
Date: Mon, 12 Aug 2024 18:57:14 +0000
Message-ID: <332982.c2284706656@nixpkgs.nixlore.dev>
In-Reply-To: <332982@nixpkgs.nixlore.dev>
References: <332982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/332982#issuecomment-2284706656
X-GitHub-Login: xworld21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> hmm, just tested that and I'm able to reproduce the failing test on native x86_64-darwin, so it does not look like a rosetta issue

@konradmalik could it be a sandbox issue? What are your sandbox settings? Mine are default (i.e. no sandbox line in /etc/nix/nix.conf). Edit: and I believe my nix daemon is 2.18.5.
