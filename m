From: "uninsane" <uninsane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dvdauthor: fix cross build
Date: Tue, 14 Jan 2025 03:48:27 +0000
Message-ID: <373460.c2588878612@nixpkgs.nixlore.dev>
In-Reply-To: <373460@nixpkgs.nixlore.dev>
References: <373460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373460#issuecomment-2588878612
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

freetype and xml2 pkg config fixes have both been upstreamed, upstream just hasn't made a release since 2017:
- [xml2](https://github.com/ldo/dvdauthor/commit/45705ece5ec5d7d6b9ab3e7a68194796a398e855)
- [freetype](https://github.com/ldo/dvdauthor/commit/d5bb0bdd542c33214855a7062fcc485f8977934e)

i wonder if we could just bump dvdauthor to `0.7.2-unstable-*` to fix this properly?
