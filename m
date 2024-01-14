From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] scout: init at 0.15.1
Date: Sun, 14 Jan 2024 09:55:10 +0000
Message-ID: <280224.r1820191682@nixpkgs.nixlore.dev>
In-Reply-To: <280224@nixpkgs.nixlore.dev>
References: <280224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280224#pullrequestreview-1820191682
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
- [x] package builds (see https://github.com/NixOS/nixpkgs/pull/280224#issuecomment-1890903044)

- [ ] all depending packages build
- [x] tested on x86_64

```bash
...ew/pr-280224]$ ./results/scout/bin/scout 
A fast and portable url fuzzer and spider - see https://github.com/liamg/scout for more information

Usage:
  scout [command]

Available Commands:
  help        Help about any command
[...]
```

Looks good to me.

Reviewed-by: fabaff <fabaff@users.noreply.github.com>
