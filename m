From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jqjq: init at 0-unstable-2025-06-02
Date: Sun, 29 Jun 2025 07:00:56 +0000
Message-ID: <420108.c3016358027@nixpkgs.nixlore.dev>
In-Reply-To: <420108@nixpkgs.nixlore.dev>
References: <420108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420108#issuecomment-3016358027
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> [`jqjq`](https://github.com/wader/jqjq) currently has 725 stars on GitHub, would that be considered used by many others?

I think the stars here are not like other projects, which express people's praise for its "usefulness", but more of a praise for its realization of the prototype that jq can bootstrap to a certain extent.

But at the same time, it doesn't make sense to use jq's bootstrapped implementation in any production environment. You can't get better performance (on the contrary, you may get worse performance), nor can you use it to do things that jq itself can't do. Therefore, the probability that people actually use this implementation is relatively low. That being said, if we end up finding that it becomes a dependency of software that can be packaged, we will still choose to package it.

Here I think people may compare it with pypy. Pypy does have better performance than python in some aspects (See https://doc.pypy.org/en/latest/cpython_differences.html), and there are projects that explicitly require it.
