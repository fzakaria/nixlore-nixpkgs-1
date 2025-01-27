From: "octvs" <octvs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python312Packages.papis: 0.13 -> 0.14
Date: Mon, 27 Jan 2025 17:49:40 +0000
Message-ID: <354823.c2616502010@nixpkgs.nixlore.dev>
In-Reply-To: <354823@nixpkgs.nixlore.dev>
References: <354823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354823#issuecomment-2616502010
X-GitHub-Login: octvs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi there, 

> papis started telling me that it is missing whoosh. And indeed I can see that
> the dependency on whoosh disappeared with the upgrade. 

The relevant changes were added by @GaetanLepage on [1] [2], which found its
way into [3]. Maybe he could elaborate?

[1]: https://github.com/NixOS/nixpkgs/commit/bbca6d9e426de5d61d38768e2da0b8b5c17aae62
[2]: https://github.com/NixOS/nixpkgs/pull/354823#issuecomment-2495663893
[3]: https://github.com/NixOS/nixpkgs/commit/bfec9ac865899a6d6f86b3e9bd9c0b773f51f3dc
