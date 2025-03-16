From: "digitalrane" <digitalrane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gitlab-runner: 17.2.0 -> 17.6.0
Date: Sun, 16 Mar 2025 21:05:57 +0000
Message-ID: <356040.c2727646747@nixpkgs.nixlore.dev>
In-Reply-To: <356040@nixpkgs.nixlore.dev>
References: <356040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356040#issuecomment-2727646747
X-GitHub-Login: digitalrane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I propose a switch to make as upstream does: [leona-ya@9bb4e9b](https://github.com/leona-ya/nixpkgs/commit/9bb4e9bf362f5edb9688df6c88ba2fde59784111)

@leona-ya Thank you! I think  this change makes a lot of sense! do you think it would be best to open a new PR with those changes (I can take care of this)?

perhaps if @bkp5190 has the spare time we could push that change to this branch and then update the title?

either way, I definitely think using make and mirroring more closely the upstream build approach would be good for reducing nixpkgs maintainer burden
