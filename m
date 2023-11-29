From: "onemoresuza" <onemoresuza@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] openshot-qt: 3.0.0 -> 3.1.1
Date: Wed, 29 Nov 2023 15:07:50 +0000
Message-ID: <270726.r1755503680@nixpkgs.nixlore.dev>
In-Reply-To: <270726@nixpkgs.nixlore.dev>
References: <270726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270726#pullrequestreview-1755503680
X-GitHub-Login: onemoresuza
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

# Reviewd points

Result of `nixpkgs-review pr 270726` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built:

- openshot-qt
- openshot-qt.dist

- [X] package name fits guidelines
- [X] package version fits guidelines
- [X] package builds on x86_64-linux
- [X] executables tested on x86_64-linux
- [X] all depending packages build
- [X] patches have a comment describing either the upstream URL or a reason why the patch wasn't upstreamed
- [X] patches that are remotely available are fetched rather than vendored

# Possible improvements

1. `fetchpatch` is not used, so it may be removed.
