From: "Yarny0" <Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bc: 1.08.1 -> 1.08.2
Date: Thu, 05 Jun 2025 17:03:39 +0000
Message-ID: <412253.r2901165467@nixpkgs.nixlore.dev>
In-Reply-To: <412253@nixpkgs.nixlore.dev>
References: <412253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412253#pullrequestreview-2901165467
X-GitHub-Login: Yarny0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

#### Review per https://github.com/NixOS/nixpkgs/tree/c2a03962b8e24e669fb37b7df10e7c79531ff1a4/pkgs#package-updates

##### Reviewed points

- [x] package name fits guidelines
- [x] package version fits guidelines
- [x] package builds on `x86_64-linux`
- [x] executables tested on `x86_64-linux`
- [x] any change of upstream are verified
- [ ] all depending packages build
- [x] patches have a comment describing either the upstream URL or a reason why the patch wasn't upstreamed
- [x] patches that are remotely available are fetched rather than vendored

More (tested after cherry-picking onto [recent `nixos-unstable`](https://github.com/NixOS/nixpkgs/tree/c2a03962b8e24e669fb37b7df10e7c79531ff1a4/pkgs#package-updates)):

- [x] tested some very basic calculations (`+`, `-`, `*`, `/`) with `bc` and with `dc`

##### Possible improvements

`lzip` seems necessary -- `bc` doesn't build without anymore.  That could be noted in the commit message to motivate the addition of `lzip` to the dependency list.  It would be even better to note *what* this is now needed for, but I wasn't able to find out myself and it is good as it is.

Reviewed-by: Yarny0 <Yarny0@users.noreply.github.com>
