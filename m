From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport staging-24.05] ffado: fix hash
Date: Thu, 13 Jun 2024 13:02:59 +0000
Message-ID: <318364.c2165609014@nixpkgs.nixlore.dev>
In-Reply-To: <318364@nixpkgs.nixlore.dev>
References: <318364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318364#issuecomment-2165609014
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This broke the package. The expected hash is `sha256-0iFXYyGctOoHCdc232Ud80/wV81tiS7ItiS0uLKyq2Y=` (which was correct before your commit) Please review your own commits before merging.

```
$ nix hash to-sri --type sha256 $(nix-prefetch-url http://www.ffado.org/files/libffado-2.4.8.tgz)
path is '/nix/store/hybfr7g58qi4kqwp5gx5yp5a13rdd0gr-libffado-2.4.8.tgz'
sha256-0iFXYyGctOoHCdc232Ud80/wV81tiS7ItiS0uLKyq2Y=
```
