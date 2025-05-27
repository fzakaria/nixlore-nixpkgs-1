From: "Yarny0" <Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] strace: 6.14 -> 6.15
Date: Tue, 27 May 2025 17:14:24 +0000
Message-ID: <411295.r2871912610@nixpkgs.nixlore.dev>
In-Reply-To: <411295@nixpkgs.nixlore.dev>
References: <411295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411295#pullrequestreview-2871912610
X-GitHub-Login: Yarny0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

#### Review per https://github.com/NixOS/nixpkgs/tree/62b852f6c6742134ade1abdd2a21685fd617a291/pkgs#package-updates

##### Reviewed points

- [x] package name fits guidelines
- [x] package version fits guidelines
- [x] package builds on `x86_64-linux`
- [x] executables tested on `x86_64-linux`
- [ ] all depending packages build
- [x] patches have a comment describing either the upstream URL or a reason why the patch wasn't upstreamed
- [x] patches that are remotely available are fetched rather than vendored

More, tested after cherry-picking onto [current `nixos-unstable`](https://github.com/NixOS/nixpkgs/tree/62b852f6c6742134ade1abdd2a21685fd617a291):

- [x] `strace true`
- [x] `echo . . . . | strace -ff --output=/tmp/strace.log -ttt xargs -n1 -P4 true`
- [x] `strace-log-merge strace.log`

Reviewed-by: Yarny0 <Yarny0@users.noreply.github.com>
