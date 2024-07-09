From: "ParetoOptimalDev" <ParetoOptimalDev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rocmPackages_6: fix builds by using python311
Date: Tue, 09 Jul 2024 19:00:35 +0000
Message-ID: <324235.c2218434721@nixpkgs.nixlore.dev>
In-Reply-To: <324235@nixpkgs.nixlore.dev>
References: <324235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324235#issuecomment-2218434721
X-GitHub-Login: ParetoOptimalDev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ```nix
> elf.lib.makeScope
> ```

I was also trying to figure this out and tried searching for examples that could shed some light but nothing became obvious after looking at:

https://sourcegraph.com/search?q=context:global+lang:nix+type:file+makeScope+AND+python&patternType=keyword&sm=0
