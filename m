From: "onemoresuza" <onemoresuza@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] hare: enable cross-compilation
Date: Wed, 06 Mar 2024 14:25:25 +0000
Message-ID: <292608.c1980988474@nixpkgs.nixlore.dev>
In-Reply-To: <292608@nixpkgs.nixlore.dev>
References: <292608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292608#issuecomment-1980988474
X-GitHub-Login: onemoresuza
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've patched `hare` so that it does not build `haredoc`, since the latter relies on the freshly build `$(BINOUT)/hare`, which makes cross-compilation not possible.

Now, `haredoc` is has its own package.
