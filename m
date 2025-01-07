From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] treewide: remove with lib in meta, will be dismembered later
Date: Tue, 07 Jan 2025 14:25:41 +0000
Message-ID: <371665.c2575419094@nixpkgs.nixlore.dev>
In-Reply-To: <371665@nixpkgs.nixlore.dev>
References: <371665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371665#issuecomment-2575419094
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm confused, where is the CI check? Why did you start by doing the change instead of enforcing it first into CI for new files?

I also had to learn about the problem.

BTW `rg 'meta = *with lib;' -l **/*.nix` would detect the issue and list the files with the problem by consequence.

And with listing the changed files using git we can narrow the scope so only the changed files are analyzed.

I don't know exactly what would be the proper way to setup this in CI.
