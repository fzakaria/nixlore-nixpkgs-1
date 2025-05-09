From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [Backport release-24.11]: fdroidserver: 2.3a2 -> 2.4.0
Date: Fri, 09 May 2025 09:55:29 +0000
Message-ID: <404297.r2827749818@nixpkgs.nixlore.dev>
In-Reply-To: <404297@nixpkgs.nixlore.dev>
References: <404297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404297#pullrequestreview-2827749818
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could you use `-x` when cherry-picking commits?  Here is the doc: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests 

Just to be sure, there is no breaking change in these bumps, right?
