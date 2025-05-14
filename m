From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] burpsuite 2025.2.3 -> 2025.4.2, add yechielw as a maintainer
Date: Wed, 14 May 2025 21:44:11 +0000
Message-ID: <406090.c2881653914@nixpkgs.nixlore.dev>
In-Reply-To: <406090@nixpkgs.nixlore.dev>
References: <406090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406090#issuecomment-2881653914
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> should I change the PR to stable?

I usually don't do `stable` on hosts which I'm using with tools like burp. burp isn't a dependency for other packages or a library, we could backport it to `stable`. If one take care about the testing.

> ...do you think it can be a good idea to split burpsuite veriants into 2 individual packages...

There is not much benefit from my point of view. `community` is the default for the package and I guess that people who are going for pro are able to get it done.

The commit messages for [dae10d0](https://github.com/NixOS/nixpkgs/pull/406090/commits/dae10d0ac83a73a2535da1b10a7274c5af56f200) is wrong. The changes doesn't affect `maintainers` but `burpsuite`.
