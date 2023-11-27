From: "onemoresuza" <onemoresuza@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] goredo: 2.4.0 -> 2.5.0
Date: Mon, 27 Nov 2023 21:03:08 +0000
Message-ID: <270409.r1751353383@nixpkgs.nixlore.dev>
In-Reply-To: <270409@nixpkgs.nixlore.dev>
References: <270409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270409#pullrequestreview-1751353383
X-GitHub-Login: onemoresuza
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

# Reviewed points

Result of `nixpkgs-review pr 270409` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built:

- goredo
- goredo.info

- [X] package name fits guidelines
- [X] package version fits guidelines
- [X] package builds on x86_64-linux
- [X] executables tested on x86_64-linux
- [X] all depending packages build
- [ ] patches have a comment describing either the upstream URL or a reason why the patch wasn't upstreamed
- [ ] patches that are remotely available are fetched rather than vendored

# Comments

1. Is there a reason for the `fix-tests.diff` patch to be vendored instead of
   fetched? If so, please describe it with a comment above it in the `patches`
   list.
