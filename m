From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bruteforce-salted-openssl: init at 1.4.2
Date: Thu, 18 Jan 2024 07:18:50 +0000
Message-ID: <281308.r1829012392@nixpkgs.nixlore.dev>
In-Reply-To: <281308@nixpkgs.nixlore.dev>
References: <281308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281308#pullrequestreview-1829012392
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
- [x] package builds (see https://github.com/NixOS/nixpkgs/pull/281308#issuecomment-1897930775)
- [ ] all depending packages build
- [x] tested on x86_64
```bash
...ew/pr-281308]$ ./results/bruteforce-salted-openssl/bin/bruteforce-salted-openssl 

bruteforce-salted-openssl 1.4.2

Usage: ./results/bruteforce-salted-openssl/bin/bruteforce-salted-openssl [options] <filename>

Options:
  -1           Stop the program after finding the first password candidate.

[...]
```
Looks good to me.

Reviewed-by: fabaff <fabaff@users.noreply.github.com>
