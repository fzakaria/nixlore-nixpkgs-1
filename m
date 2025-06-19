From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.blink-pairs: 0.2.0 -> 0.3.0
Date: Thu, 19 Jun 2025 13:14:56 +0000
Message-ID: <418047.c2988068492@nixpkgs.nixlore.dev>
In-Reply-To: <418047@nixpkgs.nixlore.dev>
References: <418047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418047#issuecomment-2988068492
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Current build failure preventing auto update due to stable -> nightly rust change:
> 
> This can be fixed by adding `env.RUSTC_BOOTSTRAP = 1;`. Theres [47 uses of this in nixpkgs](https://github.com/search?q=repo:NixOS/nixpkgs+RUSTC_BOOTSTRAP&type=code)

Thanks, appreciate it!
