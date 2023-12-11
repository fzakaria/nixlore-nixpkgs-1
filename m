From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] urlview: fix build with clang 16
Date: Mon, 11 Dec 2023 19:40:07 +0000
Message-ID: <273406.c1850763133@nixpkgs.nixlore.dev>
In-Reply-To: <273406@nixpkgs.nixlore.dev>
References: <273406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273406#issuecomment-1850763133
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> urlview appears unmaintained, so it seems unlikely that we will see these warning fixed upstream

As a maintainer (and neomutt user who frequently uses urlview as a result) I did some research and it seems as if `urlscan` is a viable alternative that also displays where a link is coming from, something that I missed in urlview for quite a while.

That means that I'll be stepping down as maintainer here since I have no use for it anymore.

While I appreciate your work here, I'm wondering if there's any point in keeping the package in here considering that upstream is dead. My suggestion is to drop it and suggest in a `urlview = throw` to switch to `urtlscan`.
