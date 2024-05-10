From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python311Packages.plotnine: 0.13.5 -> 0.13.6
Date: Fri, 10 May 2024 14:05:54 +0000
Message-ID: <310533.c2104672968@nixpkgs.nixlore.dev>
In-Reply-To: <310533@nixpkgs.nixlore.dev>
References: <310533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310533#issuecomment-2104672968
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> should we mark them as broken on darwin and have they been broken before the update?

It is actually `python311Packages.statsmodels` that is broken on darwin.
- This is already the case on `master` (so not a regression)
- I have properly marked it as broken
