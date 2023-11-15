From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rbdoom-3-bfg: apply upstream patch; fix build
Date: Wed, 15 Nov 2023 10:26:13 +0000
Message-ID: <267340.c1812189179@nixpkgs.nixlore.dev>
In-Reply-To: <267340@nixpkgs.nixlore.dev>
References: <267340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267340#issuecomment-1812189179
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 267340` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- rbdoom-3-bfg

Patch lookgs good, and it builds and links to the store just fine. No game assets seem to be included, but this was also discussed in prior PRs, so i consider it intentional
