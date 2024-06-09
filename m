From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.tensordict: disable flaky test on aarch64-linux
Date: Sun, 09 Jun 2024 12:01:18 +0000
Message-ID: <318508.c2156495209@nixpkgs.nixlore.dev>
In-Reply-To: <318508@nixpkgs.nixlore.dev>
References: <318508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318508#issuecomment-2156495209
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Can you make sure we have Python 3.12 support? I think sending a patch upstream to replace strtobool usage could be a start.
> 
> https://github.com/pypa/distutils/blob/4549de12976703a135c0b9db71e5aaa3ba0f34a6/distutils/util.py#L334

According to the maintainer of `torchrl`, python 3.12 support was recently not yet possible: https://github.com/pytorch/rl/issues/2035#issuecomment-2102970518

Maybe `tensordict` can work on 3.12 though.
