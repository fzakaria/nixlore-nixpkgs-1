From: "Flakebi" <Flakebi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] vulkan-cts: 1.3.10.0 -> 1.4.1.3
Date: Tue, 25 Mar 2025 16:03:03 +0000
Message-ID: <391105.c2751769204@nixpkgs.nixlore.dev>
In-Reply-To: <391105@nixpkgs.nixlore.dev>
References: <391105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391105#issuecomment-2751769204
X-GitHub-Login: Flakebi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems like `deqp-vksc` does not work correctly at the moment, so I’d also be fine with just dropping it.
```bash
$ deqp-vksc -n dEQP-VKSC.info.device
…
FATAL ERROR: Couldn't match tags from sub.qpa Subprocess failed with exit code 0(0) at vktTestPackage.cpp:1009
```
