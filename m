From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos-generate-config: correct search command
Date: Thu, 14 Dec 2023 12:59:11 +0000
Message-ID: <270703.c1855807411@nixpkgs.nixlore.dev>
In-Reply-To: <270703@nixpkgs.nixlore.dev>
References: <270703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270703#issuecomment-1855807411
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think we should instead go back to the old `nix-env -qaP` command, and suggest search.nixos.org as an alternative; the biggest problem with the command you suggest is that (given the current global registry) it searches nixpkgs-unstable as opposed to the package set actually used to build the system, but it's also quite unwieldy...
