From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] galleta: init at 20040505_1
Date: Sun, 14 Jan 2024 09:58:09 +0000
Message-ID: <278094.r1820192157@nixpkgs.nixlore.dev>
In-Reply-To: <278094@nixpkgs.nixlore.dev>
References: <278094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278094#pullrequestreview-1820192157
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- [x] package path fits guidelines
- [x] package name fits guidelines
- [x] package version fits guidelines
- [x] `meta.description` is set and fits guidelines
- [x] `meta.license` fits upstream license
- [x] `meta.maintainers` is set
- [x] package builds (see https://github.com/NixOS/nixpkgs/pull/278094#issuecomment-1888786799)

- [ ] all depending packages build
- [x] tested on x86_64
```bash
...ew/pr-278094]$ ./results/galleta/bin/galleta 

Usage:  galleta [options] <filename>
	-d Field Delimiter (TAB by default)
```
Looks good to me.

Reviewed-by: fabaff <fabaff@users.noreply.github.com>
