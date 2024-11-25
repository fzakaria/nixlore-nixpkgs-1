From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] iproute2: fix build on recent musl
Date: Mon, 25 Nov 2024 11:29:06 +0000
Message-ID: <356940.c2497752101@nixpkgs.nixlore.dev>
In-Reply-To: <356940@nixpkgs.nixlore.dev>
References: <356940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356940#issuecomment-2497752101
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

iproute2 was bumped to 6.12.0 in #357483

When cherry-picking e74ce644d04bda2fc239ade98f5b139655fda827 onto master, I was able to build `pkgsCross.musl64.iproute2`
