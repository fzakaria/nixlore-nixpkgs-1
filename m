From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python311Packages.keras: 3.2.1 -> 3.3.3
Date: Mon, 20 May 2024 22:09:55 +0000
Message-ID: <312985.c2121298223@nixpkgs.nixlore.dev>
In-Reply-To: <312985@nixpkgs.nixlore.dev>
References: <312985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312985#issuecomment-2121298223
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> actually it looks like this is breaking wandb. do you happen to have the logs for that build failure?

This is weird indeed.
It does break in the `nixpkgs-review` (I have just tried it again).
~~However, re-basing my branch on the latest `master` and `nix-build -A python311Packages.wandb` works fine...~~
I was on the wrong PR. it does fail in the same way.
