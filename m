From: "Yarny0" <Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-23.05] plasma-workspace: 5.27.9 -> 5.27.9.1
Date: Sun, 29 Oct 2023 20:26:51 +0000
Message-ID: <263840.c1784216538@nixpkgs.nixlore.dev>
In-Reply-To: <263840@nixpkgs.nixlore.dev>
References: <263840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263840#issuecomment-1784216538
X-GitHub-Login: Yarny0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

##### Reviewed points

- [x] package name fits guidelines
- [x] package version fits guidelines
- [x] package build on x86-64
- [x] ~~executables~~ tested on x86-64
- [ ] all depending packages build


##### Comments

This is acceptable for backport and I recommend merging it, as it fixes the logout plasmoid, which got broken by https://github.com/NixOS/nixpkgs/pull/263301 (tested with english and german locale).
