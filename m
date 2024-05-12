From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] imagemagick: 7.1.1-30 -> 7.1.1-32
Date: Sun, 12 May 2024 11:45:42 +0000
Message-ID: <307309.c2106218710@nixpkgs.nixlore.dev>
In-Reply-To: <307309@nixpkgs.nixlore.dev>
References: <307309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307309#issuecomment-2106218710
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Result of `nixpkgs-review pr 307309` run on aarch64-darwin [1](https://github.com/Mic92/nixpkgs-review)
> 68 packages marked as broken and skipped:
> 324 packages failed to build:

Looks like the review tool did not manage to build even `imagemagic` for you. Can you have a look if those are legitimate failures or those are some generic darwin failures?
