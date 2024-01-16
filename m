From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bruteforce-wallet: init at 1.5.3
Date: Tue, 16 Jan 2024 21:33:30 +0000
Message-ID: <281302.r1825173923@nixpkgs.nixlore.dev>
In-Reply-To: <281302@nixpkgs.nixlore.dev>
References: <281302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281302#pullrequestreview-1825173923
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [x] package path fits guidelines
- [x] package name fits guidelines
- [x] package version fits guidelines
- [x] `meta.description` is set and fits guidelines
- [ ] `meta.license` fits upstream license
- [x] `meta.maintainers` is set
- [x] package builds (see https://github.com/NixOS/nixpkgs/pull/281302#issuecomment-1894513469)
- [ ] all depending packages build
- [x] tested on x86_64
```bash
...ew/pr-281302-1]$ ./results/bruteforce-wallet/bin/bruteforce-wallet 

bruteforce-wallet 1.5.3

Usage: ./results/bruteforce-wallet/bin/bruteforce-wallet [options] <wallet file>

Options:
  -b <string>  Beginning of the password.
                 default: ""
[...]
```
Looks good if the license is adjusted.
