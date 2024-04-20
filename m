From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lnav: 0.11.2 -> 0.12.1
Date: Sat, 20 Apr 2024 11:11:41 +0000
Message-ID: <304752.r2013071860@nixpkgs.nixlore.dev>
In-Reply-To: <304752@nixpkgs.nixlore.dev>
References: <304752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304752#pullrequestreview-2013071860
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Result of `nixpkgs-review pr 304752` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- lnav
```
lnav> readline_curses.cc:839:9: error: use of undeclared identifier 'ptsname_r'; did you mean 'ttyname_r'?
lnav>     if (ptsname_r(
lnav>         ^~~~~~~~~
lnav>         ttyname_r
```
