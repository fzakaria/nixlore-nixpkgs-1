From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] typst: add initial support for typst packages
Date: Fri, 03 Jan 2025 18:39:21 +0000
Message-ID: <369283.r2529521597@nixpkgs.nixlore.dev>
In-Reply-To: <369283@nixpkgs.nixlore.dev>
References: <369283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369283#pullrequestreview-2529521597
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Regarding the actual package set, even though we can't import from Universe directly, it might still be a good idea to scrape it for information and build packages automatically. [`typst.toml`](https://github.com/typst/packages/blob/main/packages/preview/a2c-nums/0.0.1/typst.toml) gives us all of the necessary information to build each package.
