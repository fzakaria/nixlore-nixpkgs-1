From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python311Packages.coffea: 2024.2.2 -> 2024.4.1
Date: Fri, 12 Apr 2024 08:46:01 +0000
Message-ID: <303043.c2051311314@nixpkgs.nixlore.dev>
In-Reply-To: <303043@nixpkgs.nixlore.dev>
References: <303043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303043#issuecomment-2051311314
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If it's rethrown as ValueError, just fix that?

Yes:
```
ERROR dask - ValueError: Must install dask-expr to activate query planning.
```
I'll try to fix it.
