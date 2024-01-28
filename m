From: "slam-bert" <slam-bert@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: rmg: License Violation
Date: Sun, 28 Jan 2024 19:42:01 +0000
Message-ID: <282736.c1913701262@nixpkgs.nixlore.dev>
In-Reply-To: <282736@nixpkgs.nixlore.dev>
References: <282736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/282736#issuecomment-1913701262
X-GitHub-Login: slam-bert
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello! It seems that upstream actually added an option to disable `angrylion-plus` in `>=0.5.6` version of `rmg`.

`rmg-0.5.6`, from my testing, gives me an error when I try to run it. You can find more info in this [pull request](https://github.com/NixOS/nixpkgs/pull/284124). So, i think merging the pull request linked to this issue is the best option right now.
