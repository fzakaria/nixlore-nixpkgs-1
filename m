From: "Silveere" <Silveere@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: gimpPlugins.gap
Date: Tue, 12 Mar 2024 02:28:26 +0000
Message-ID: <294707.c1989857687@nixpkgs.nixlore.dev>
In-Reply-To: <294707@nixpkgs.nixlore.dev>
References: <294707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/294707#issuecomment-1989857687
X-GitHub-Login: Silveere
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This doesn't seem to have actually fixed the build failure. I tried building `gimpPlugins.gap` against `48dbdff7` (the PR merge commit) as well as `master` and it still fails with the same error. 

https://gist.github.com/Silveere/863beadde508a83cc67b2a49e4289e3f
