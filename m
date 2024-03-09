From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [23.11] hercules-ci, cachix: nix 2.18
Date: Sat, 09 Mar 2024 22:29:41 +0000
Message-ID: <294579.c1986997264@nixpkgs.nixlore.dev>
In-Reply-To: <294579@nixpkgs.nixlore.dev>
References: <294579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294579#issuecomment-1986997264
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ofborg build hercules-ci-agent
@ofborg build cachix
@ofborg build haskellPackages.hercules-ci-cnix-expr
