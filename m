From: "illdefined" <illdefined@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] iproute2: fix build on recent musl
Date: Mon, 25 Nov 2024 11:41:46 +0000
Message-ID: <356940.c2497780593@nixpkgs.nixlore.dev>
In-Reply-To: <356940@nixpkgs.nixlore.dev>
References: <356940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356940#issuecomment-2497780593
X-GitHub-Login: illdefined
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> iproute2 was bumped to 6.12.0 in #357483
> 
> When cherry-picking [e74ce64](https://github.com/NixOS/nixpkgs/commit/e74ce644d04bda2fc239ade98f5b139655fda827) onto master, I was able to build `pkgsCross.musl64.iproute2`

Thanks! This PR should be unnecessary then.
