From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gcc: do not allow version skew when cross-building gcc
Date: Fri, 01 Nov 2024 09:58:50 +0000
Message-ID: <352821.c2451620312@nixpkgs.nixlore.dev>
In-Reply-To: <352821@nixpkgs.nixlore.dev>
References: <352821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352821#issuecomment-2451620312
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Rebuild counts are low:

```
$ ./maintainers/scripts/rebuild-amount.sh HEAD^

      1 release-checks
      7 x86_64-darwin
    229 x86_64-linux
```
