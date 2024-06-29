From: "opl-" <opl-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: SDDM Greeter crashes in some combination used with kwin
Date: Sat, 29 Jun 2024 19:21:04 +0000
Message-ID: <311450.c2198315140@nixpkgs.nixlore.dev>
In-Reply-To: <311450@nixpkgs.nixlore.dev>
References: <311450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/311450#issuecomment-2198315140
X-GitHub-Login: opl-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As mentioned [here](https://github.com/NixOS/nixpkgs/issues/323396#issuecomment-2198270061), `hardware.nvidia.modesetting.enable = true;` makes SDDM start on NVIDIA proprietary driver 555.58 + kernel 6.9.7, ~~but the session ends up being unstable for me as explained [here](https://github.com/NixOS/nixpkgs/issues/323396#issuecomment-2198287487)~~.

Edit: It seems to run well enough now. See https://github.com/NixOS/nixpkgs/issues/323396#issuecomment-2198446315 for my current config.
