From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gnutls: drop lzip and lzo dependencies
Date: Sat, 05 Apr 2025 15:38:28 +0000
Message-ID: <396356.c2780862004@nixpkgs.nixlore.dev>
In-Reply-To: <396356@nixpkgs.nixlore.dev>
References: <396356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396356#issuecomment-2780862004
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Something weird (but probably not the issue of gnutls):
`nix build .#gnutls --print-out-paths` returns only `bin` and `man` outputs. `nix derivation show <...>` on the drv does list all outputs.
