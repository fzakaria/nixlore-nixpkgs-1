From: "andrewzah" <andrewzah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: optional FIPS module support for openssl 3.x
Date: Sat, 18 Oct 2025 17:09:21 +0000
Message-ID: <324013.c3418668677@nixpkgs.nixlore.dev>
In-Reply-To: <324013@nixpkgs.nixlore.dev>
References: <324013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/324013#issuecomment-3418668677
X-GitHub-Login: andrewzah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In this PR (https://github.com/NixOS/nixpkgs/pull/453273), I added an `enableFIPS` override, allowing:
```nix
openssl-fips = openssl.override { enableFIPS = true; }
```
