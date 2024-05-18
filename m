From: "soopyc" <soopyc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/forgejo: refactor secrets, add `cfg.secrets`, forgejo: build `environment-to-ini`, nixos/tests/forgejo: test `cfg.secrets` using /metrics endpoint
Date: Sat, 18 May 2024 15:18:55 +0000
Message-ID: <312523.c2118855532@nixpkgs.nixlore.dev>
In-Reply-To: <312523@nixpkgs.nixlore.dev>
References: <312523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312523#issuecomment-2118855532
X-GitHub-Login: soopyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this is notable enough to warrant an entry in the release notes. 

Might also be a good idea to set the defaults in `options` rather than `config`, or at least document them so users don't have to dig through the source to see them.
