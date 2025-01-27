From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python312Packages.papis: 0.13 -> 0.14
Date: Mon, 27 Jan 2025 18:43:47 +0000
Message-ID: <354823.c2616616012@nixpkgs.nixlore.dev>
In-Reply-To: <354823@nixpkgs.nixlore.dev>
References: <354823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354823#issuecomment-2616616012
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, I removed `whoosh` in an effort to replicate the dependencies mentioned upstream: https://github.com/papis/papis/compare/v0.13...v0.14#diff-50c86b7ed8ac2cf95bd48334961bf0530cdc77b5a56f852c5c61b89d735fd711R64-R83
As `whoosh` was not mentioned and the package was still building fine without it, I didn't see any problem.

It seems that `whoosh` is more like an optional dependencies.
https://github.com/papis/papis/blob/d396c7445dd23c5e452400efe80b37cb0baa5068/doc/source/database_structure.rst#the-database

I see no issue with adding it back.
Can you make a PR @octvs or @choreutes ?
