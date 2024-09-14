From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python312Packages.{polars,lancedb,pylance}: update and fix
Date: Sat, 14 Sep 2024 14:48:16 +0000
Message-ID: <341606.c2351017958@nixpkgs.nixlore.dev>
In-Reply-To: <341606@nixpkgs.nixlore.dev>
References: <341606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341606#issuecomment-2351017958
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> all darwin failures are present on hydra, great-tables did not yet reach hydra, but the darwin CI in #341616 seems to have failed

Yes, it seems like `great-tables` has a failing test caused by a permission denied when writing to tmp.
I am still building the artifacts but it is painfully slow.
If hydra was able to build them, I would say that we should merge and eventually tackle the remaining issues afterwards.
