From: "Yarny0" <Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pv: 1.9.7 -> 1.9.15
Date: Tue, 17 Dec 2024 16:05:32 +0000
Message-ID: <365683.c2548885816@nixpkgs.nixlore.dev>
In-Reply-To: <365683@nixpkgs.nixlore.dev>
References: <365683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365683#issuecomment-2548885816
X-GitHub-Login: Yarny0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

#### Review per https://github.com/NixOS/nixpkgs/tree/3566ab7246670a43abd2ffa913cc62dad9cdf7d5/pkgs#package-updates

##### Reviewed points

- [x] package name fits guidelines
- [x] package version fits guidelines
- [x] package builds on x86-64
- [x] executables tested on x86-64
- [ ] all depending packages build
- [ ] ~~patches have a comment describing either the upstream URL or a reason why the patch wasn't upstreamed~~
- [ ] ~~patches that are remotely available are fetched rather than vendored~~

##### Comments

Tested `pv` -- after cherry-picking onto [a recent `nixos-unstable`](https://github.com/NixOS/nixpkgs/commit/3566ab7246670a43abd2ffa913cc62dad9cdf7d5) -- with default behaviour, and also two `pv`'s with `-cN`: Looks reasonable!  I approve, can be merged.
