From: "knazarov" <knazarov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] newlib: add installation of libgloss for embedded targets
Date: Sat, 11 Jan 2025 22:36:05 +0000
Message-ID: <367275.c2585467302@nixpkgs.nixlore.dev>
In-Reply-To: <367275@nixpkgs.nixlore.dev>
References: <367275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367275#issuecomment-2585467302
X-GitHub-Login: knazarov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Would you mind [adding `libm` as well](https://github.com/bendlas/nixpkgs/commit/3c7a932e46c990ce5939780fe049f377796618fe)?
> 
> I'll also tag some more reviewers for you, some of whom were able to jump in and help guide some of my PRs in the past ...

Yeah, I just did (see latest changes). The nano.spec doesn't contain explicit reference to libm as it did for libgloss, but I don't see it as a problem either way.
