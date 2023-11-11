From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python311Packages.setuptools-trial: rename from setuptoolsTrial
Date: Sat, 11 Nov 2023 10:09:21 +0000
Message-ID: <266826.c1806772771@nixpkgs.nixlore.dev>
In-Reply-To: <266826@nixpkgs.nixlore.dev>
References: <266826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266826#issuecomment-1806772771
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 266826` at 163d14dd run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  6 packages built successfully:

- buildbot
- buildbot-full
- buildbot-ui
- buildbot-worker
- python310Packages.setuptools-trial
- python311Packages.setuptools-trial

--------

Result of `nixpkgs-review pr 266826` at 163d14dd run on aarch64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- buildbot-worker <https://gist.github.com/natsukium/52f627d461ac955c26754289f3d28330>

  2 packages built successfully:

- python310Packages.setuptools-trial
- python311Packages.setuptools-trial

I guess `buildbot-worker` fails due to the darwin sandbox.
