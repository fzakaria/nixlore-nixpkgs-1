From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `python311Packages.wandb` build failure on x86_64-linux as of `a6a71ed2`
Date: Sat, 23 Mar 2024 00:01:23 +0000
Message-ID: <297949.c2016192933@nixpkgs.nixlore.dev>
In-Reply-To: <297949@nixpkgs.nixlore.dev>
References: <297949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/297949#issuecomment-2016192933
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> python-updates runs which make the python package set maintainable

As evidenced by this issue, python-updates is breaking packages... the opposite of increasing maintainability! [This is not the first time this has happened.](https://discourse.nixos.org/t/nixpkgss-current-development-workflow-is-not-sustainable/18741) 

It is incumbent on commit authors to test their changes before merging and produce fixes/rollbacks when their changes result in breakages.
