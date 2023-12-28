From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] eclipses: 2023-09 -> 2023-12
Date: Thu, 28 Dec 2023 09:20:32 +0000
Message-ID: <277241.c1870974279@nixpkgs.nixlore.dev>
In-Reply-To: <277241@nixpkgs.nixlore.dev>
References: <277241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277241#issuecomment-1870974279
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 277241` run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- eclipses.eclipse-dsl

  8 packages built:

- eclipses.eclipse-committers
- eclipses.eclipse-cpp
- eclipses.eclipse-java
- eclipses.eclipse-jee
- eclipses.eclipse-modeling
- eclipses.eclipse-platform
- eclipses.eclipse-rcp
- eclipses.eclipse-sdk

<hr/>
```
error: hash mismatch in fixed-output derivation '/nix/store/p9p5syvilry2jq5ldgz5w126sfal1gb8-eclipse-dsl-2023-12-R-linux-gtk-aarch64.tar.gz.drv':
         specified: sha256-GPgD29d81YFtHtqqb66io1BwbNuHTqVZYrY4Oh4MojQ=
            got:    sha256-wuh6IZtRPDNJAVcfukFjZfuOVJgfj2zI616YNDnRgWM=
error: 1 dependencies of derivation '/nix/store/nf4w0j6ya45xm8ag4bk29rchq18lspms-eclipse-dsl-4.30.drv' failed to build

```
