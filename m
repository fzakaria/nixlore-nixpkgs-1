From: "Yarny0" <Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cups: 2.4.11 -> 2.4.12
Date: Thu, 05 Jun 2025 17:01:09 +0000
Message-ID: <413713.r2901152387@nixpkgs.nixlore.dev>
In-Reply-To: <413713@nixpkgs.nixlore.dev>
References: <413713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413713#pullrequestreview-2901152387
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
- [ ] executables tested on `x86_64-linux`
- [x] any change of upstream are verified
- [ ] all depending packages build
- [x] patches have a comment describing either the upstream URL or a reason why the patch wasn't upstreamed
- [x] patches that are remotely available are fetched rather than vendored

More (tested after cherry-picking onto [recent `nixos-unstable`](https://github.com/NixOS/nixpkgs/tree/c2a03962b8e24e669fb37b7df10e7c79531ff1a4/pkgs#package-updates)):

- [x] `cups.tests` pass

Reviewed-by: Yarny0 <Yarny0@users.noreply.github.com>
