From: "JasmineLowen" <JasmineLowen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rerun: 0.13.0 -> 0.18.2
Date: Fri, 16 Aug 2024 17:45:27 +0000
Message-ID: <334854.c2293910295@nixpkgs.nixlore.dev>
In-Reply-To: <334854@nixpkgs.nixlore.dev>
References: <334854@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334854#issuecomment-2293910295
X-GitHub-Login: JasmineLowen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > [rerun-cli: 0.13.0 -> 0.17.0](https://github.com/NixOS/nixpkgs/pull/334854/commits/5a672f49c39aec9830c909c7c0cb75c51e086143)
> 
> The name of the package in nixpkgs is `rerun`, that should reflect in the commit message in order to trigger Ofborg. It seems like upstream has changed the target name in their cargo file? I'm not opposed to renaming the attribute to `rerun-cli` instead of `rerun` (with an alias), although I feel like that'd be unnecessary friction

I think in the end it's just the package name that changed and is now called `rerun-cli`. The binary is still named `rerun`. I'll change the title of the PR
