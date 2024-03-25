From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `python311Packages.wandb` build failure on x86_64-linux as of `a6a71ed2`
Date: Mon, 25 Mar 2024 20:46:23 +0000
Message-ID: <297949.c2018884535@nixpkgs.nixlore.dev>
In-Reply-To: <297949@nixpkgs.nixlore.dev>
References: <297949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/297949#issuecomment-2018884535
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> As evidenced by this issue, python-updates is breaking packages... the opposite of increasing maintainability!

Having a severely outdated package set is also increasing the burden on everyone and maintaining packages harder which outweighs the occasional breakage.

> It is incumbent on commit authors to test their changes before merging and produce fixes/rollbacks when their changes result in breakages.

This is not always possible, otherwise merging any update to a package that has more than a few hundred reverse deps becomes impossible and we are basically halting nixpkgs to a grind.
