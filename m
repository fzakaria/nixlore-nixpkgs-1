From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ffado: fix hash, see https://ffado.org/posts/ffado-2.4.8-tarball_fix/
Date: Wed, 05 Jun 2024 12:37:55 +0000
Message-ID: <317396.r2099017365@nixpkgs.nixlore.dev>
In-Reply-To: <317396@nixpkgs.nixlore.dev>
References: <317396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317396#pullrequestreview-2099017365
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
Running phase: unpackPhase
unpacking source archive /nix/store/hybfr7g58qi4kqwp5gx5yp5a13rdd0gr-libffado-2.4.8.tgz
source root is libffado-2.4.8/libffado
setting SOURCE_DATE_EPOCH to timestamp 1645791910 of file libffado-2.4.8/libffado/ffado.h.in
Running phase: patchPhase
substitute(): ERROR: file './support/tools/ffado-diag.in' does not exist
```
