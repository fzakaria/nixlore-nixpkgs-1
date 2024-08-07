From: "eveeifyeve" <eveeifyeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Add `pnpmInstallHook`?
Date: Wed, 07 Aug 2024 08:55:30 +0000
Message-ID: <317927.c2272966569@nixpkgs.nixlore.dev>
In-Reply-To: <317927@nixpkgs.nixlore.dev>
References: <317927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/317927#issuecomment-2272966569
X-GitHub-Login: eveeifyeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Here are my thoughts on adding another builder, I think there should be one builder that has the support for `deno`, `bun`, `yarn`, and etc called `buildNodePackage` as adding another builder is kinda adding a builder when instead you could combine it into one and keep it simple(kiss rule). but this would be good as if there is a new package manager you can just add support into the builder rather than creating a whole builder.

And for people who don't want to use the builder and want to fetch deps what if you introduce `fetchNodeDeps` which as above has support for all the package managers which fetches deps and not create a whole fetcher.
