From: "oxalica" <oxalica@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/steam: include fonts from system
Date: Wed, 10 Apr 2024 00:12:50 +0000
Message-ID: <302862.c2046230738@nixpkgs.nixlore.dev>
In-Reply-To: <302862@nixpkgs.nixlore.dev>
References: <302862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302862#issuecomment-2046230738
X-GitHub-Login: oxalica
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just tested this PR. It evals and works for me. I have noto-fonts-cjk-* in system fonts and steam can correctly render Chinese characters now.

> It evals, but as I alluded to on the revert PR it turns out to not be a good solution. It just chooses a font at random without really respecting fontconfig.

I think something is better than nothing though.
