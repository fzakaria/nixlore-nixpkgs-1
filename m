From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ibus-engines.mozc: fix build issue
Date: Thu, 18 Jan 2024 12:43:09 +0000
Message-ID: <281674.c1898410839@nixpkgs.nixlore.dev>
In-Reply-To: <281674@nixpkgs.nixlore.dev>
References: <281674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281674#issuecomment-1898410839
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 281674` run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  7 packages built:

- emacsPackages.ac-mozc
- emacsPackages.mozc
- emacsPackages.mozc-cand-posframe
- emacsPackages.mozc-im
- emacsPackages.mozc-popup
- emacsPackages.mozc-temp
- ibus-engines.mozc

while it fixes the build issue, I would like to see alternative fix ( possibly downgrade clang etc )

@pineapplehunter do you have any suggestions ?
