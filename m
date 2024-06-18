From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jbang: make jbang able to see itself
Date: Tue, 18 Jun 2024 12:05:59 +0000
Message-ID: <320698.c2175940421@nixpkgs.nixlore.dev>
In-Reply-To: <320698@nixpkgs.nixlore.dev>
References: <320698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320698#issuecomment-2175940421
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > You can find the commit conventions in the CONTRIBUTING.md see [`master`/CONTRIBUTING.md#commit-conventions](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md?rgh-link-date=2024-06-18T12%3A02%3A15Z#commit-conventions)
> 
> I saw that, thanks. Which part did I get wrong? It all looks OK to me, so I must be missing something still.

It should look something like `jbang: add itself to its PATH`. Commits always start with the package/module it affects, then a colon and a space, then a short description of what it does. The PR title should also be changed to be the same with the commit message
