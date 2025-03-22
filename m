From: "JuliusFreudenberger" <JuliusFreudenberger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [Backport 24.11] teleport_15: 15.4.26 -> 15.4.29; teleport_16: 16.4.14 -> 16.4.16; teleport_17: 17.2.1 -> 17.2.9
Date: Sat, 22 Mar 2025 14:36:30 +0000
Message-ID: <387339.c2745300838@nixpkgs.nixlore.dev>
In-Reply-To: <387339@nixpkgs.nixlore.dev>
References: <387339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387339#issuecomment-2745300838
X-GitHub-Login: JuliusFreudenberger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ### `x86_64-darwin`
> ❌ 6 packages failed to build:

The failing build is not [introduced by this PR](https://hydra.nixos.org/build/292786686/nixlog/1). As I have no Darwin machine, I cannot investigate further.
One hope is the newer updates, which brought some changes to the affected library. These however depend on a go 1.23.7, which has not reached `release-24.11` yet.
