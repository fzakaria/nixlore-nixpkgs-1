From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vpn-slice: fix script startup with python > 3.11 on darwin, modernize a little
Date: Sun, 09 Mar 2025 19:43:45 +0000
Message-ID: <385356.c2709037313@nixpkgs.nixlore.dev>
In-Reply-To: <385356@nixpkgs.nixlore.dev>
References: <385356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385356#issuecomment-2709037313
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @SuperSandro2000 [I guess this check for darwin is the culprit](https://github.com/dlenski/vpn-slice/blob/d1f419ad20b5e2590222a93dfa6530e6d91701a6/vpn_slice/__main__.py#L44), then later [this eats the exception backtrace](https://github.com/dlenski/vpn-slice/blob/d1f419ad20b5e2590222a93dfa6530e6d91701a6/vpn_slice/__main__.py#L587). I'll open a bug report upstream.

sigh ....

https://github.com/dlenski/vpn-slice/commit/4e26adbfd14de2be5e77933e96d353ea7d200107

Ahh, you need to run the program on darwin. I didn't do that as I only have builder for it, not runtime machine.
