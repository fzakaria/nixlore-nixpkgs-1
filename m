From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `Sourcing setup hook *default hook*` spam in writers/trivial builders
Date: Fri, 19 Jul 2024 10:33:39 +0000
Message-ID: <328229.c2238867518@nixpkgs.nixlore.dev>
In-Reply-To: <328229@nixpkgs.nixlore.dev>
References: <328229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/328229#issuecomment-2238867518
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For what it’s worth, I suspect this problem is worse on Darwin. Like, look at the sheer number of `calling 'envHostTargetHook' function hook 'useSystemCoreFoundationFramework'` lines in [this log](https://cache.nixos.org/log/5ybqmjgkvi2g2syy12r63a5hkygwsgvh-nodejs-22.3.0.drv).
