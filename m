From: "bendlas" <bendlas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/postgresql: deprecate ensurePermissions, fix ensureUsers for postgresql15
Date: Fri, 10 Nov 2023 19:22:31 +0000
Message-ID: <266270.c1806314192@nixpkgs.nixlore.dev>
In-Reply-To: <266270@nixpkgs.nixlore.dev>
References: <266270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266270#issuecomment-1806314192
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Just FWIW, if we don't merge something, we will merge a broken set of NixOS modules w.r.t. to the new Postgres release

Oh, right, there was that (been a long week, sorry) .... for the record, I'm still in favor of just downgrading to 14 for this release, as per https://github.com/NixOS/nixpkgs/pull/262741#pullrequestreview-1691476057, to buy us more time to figure it out

+ merge this (to not block anyone wishing to update to postgres 15), but leave the existing options alone for now, for anyone stuck on 14. To me that sounds like it could minimize the collateral damage ..

do you find this agreeable if we revert https://github.com/NixOS/nixpkgs/pull/254268? cc @nbdd0121 @thoughtpolice @yu-re-ka
