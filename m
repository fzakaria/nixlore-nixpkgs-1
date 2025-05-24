From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libpng: 1.6.46 -> 1.6.47
Date: Sat, 24 May 2025 11:44:08 +0000
Message-ID: <404060.c2906789150@nixpkgs.nixlore.dev>
In-Reply-To: <404060@nixpkgs.nixlore.dev>
References: <404060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404060#issuecomment-2906789150
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like the update broke `libspng` tests in `staging` as (`libpng` revert fixes test failrues):

```
$ nix build --no-link -f. -L libspng
...
libspng> Summary of Failures:
libspng>
libspng>  61/208 ch1n3p04                 FAIL            0.18s   exit status 1
libspng>  62/208 ch2n3p08                 FAIL            0.17s   exit status 1
```
