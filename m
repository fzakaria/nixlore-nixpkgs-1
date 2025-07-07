From: "jcollie" <jcollie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Ghostty: slowdowns with kernel 6.15.4
Date: Mon, 07 Jul 2025 19:34:18 +0000
Message-ID: <421442.c3046310197@nixpkgs.nixlore.dev>
In-Reply-To: <421442@nixpkgs.nixlore.dev>
References: <421442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/421442#issuecomment-3046310197
X-GitHub-Login: jcollie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Kernel 6.15.5 has been merged into master with [#422922](https://github.com/NixOS/nixpkgs/pull/422922) (and backported into 25.05 with [#422923](https://github.com/NixOS/nixpkgs/pull/422923)), which fixes the root cause of this issue.
> 
> awesome! i tried to update but am still getting the 6.15.4 kernel, same when i search for the kernel on nix package search. When will the patch arrive there, or am i doing something wrong?

It can take several days for a package to be finally available, you can track the status here:

https://nixpk.gs/pr-tracker.html?pr=422922
https://nixpk.gs/pr-tracker.html?pr=422923
