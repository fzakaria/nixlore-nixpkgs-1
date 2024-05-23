From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bruno: 1.17.0 -> 1.18.0
Date: Thu, 23 May 2024 18:54:19 +0000
Message-ID: <313904.c2127830302@nixpkgs.nixlore.dev>
In-Reply-To: <313904@nixpkgs.nixlore.dev>
References: <313904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313904#issuecomment-2127830302
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I wonder if this is related to something in `master` but not merged into this branch. It crops up for a `nixpkgs-review` but not a regular build against this branch.

It fixes the package.lock at fetch time. It's a workaround but it normally works.


![Screenshot_20240523-155301](https://github.com/NixOS/nixpkgs/assets/15693688/7d730d21-cf8f-4366-98d5-c31e071e7ef9)
