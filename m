From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] llvmPackages_12: build from monorepo source
Date: Sat, 09 Nov 2024 06:11:52 +0000
Message-ID: <348568.c2466071927@nixpkgs.nixlore.dev>
In-Reply-To: <348568@nixpkgs.nixlore.dev>
References: <348568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348568#issuecomment-2466071927
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Realized that actually the `haskell-updates` had already hit `staging-next` and that the revert/unrevert dance was just because it hit the trunk job a few days later. So I’m going to merge this into `staging` for 25.05 after all and we can backport it after branch‐off.
