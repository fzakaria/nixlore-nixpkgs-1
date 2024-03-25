From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] FreeBSD: Rework scope + building libc
Date: Mon, 25 Mar 2024 11:39:16 +0000
Message-ID: <298849.c2017810395@nixpkgs.nixlore.dev>
In-Reply-To: <298849@nixpkgs.nixlore.dev>
References: <298849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298849#issuecomment-2017810395
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please explain the reasons for changes in commit messages, not just the PR body, in as much detail as you can.  For core changes like this, it's really important to be able to look back and understand why things are the way they are, when there's a need to change them later.

> It adds the bare minimum number of packages to be able to cross compile the FreeBSD libc (`pkgsCross.x86_64-freebsd.freebsd.libc`)

I'm a bit confused by this, because this attribute already builds for me?
