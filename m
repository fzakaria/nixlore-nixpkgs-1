From: "onemoresuza" <onemoresuza@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] hare: refactor derivation
Date: Fri, 10 May 2024 21:55:29 +0000
Message-ID: <310688.c2105316378@nixpkgs.nixlore.dev>
In-Reply-To: <310688@nixpkgs.nixlore.dev>
References: <310688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310688#issuecomment-2105316378
X-GitHub-Login: onemoresuza
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The failure regarding `treecat` is because `haredo`, its build system, sets `HAREC` to `harec`, which causes `hare` to use the latter instead of the value embedded on the binary.

Looking into how to fix it.
