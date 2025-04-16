From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: nodejs_22 on darwin
Date: Wed, 16 Apr 2025 00:04:26 +0000
Message-ID: <350410.c2807810575@nixpkgs.nixlore.dev>
In-Reply-To: <350410@nixpkgs.nixlore.dev>
References: <350410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/350410#issuecomment-2807810575
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seeing nodejs_22 failing now on aarch64-darwin. Also seeing it fail on hydra https://hydra.nixos.org/build/294809217

I'm seeing these failures:

```
nodejs> Failed tests:
nodejs> out/Release/node --expose-internals /private/tmp/nix-build-nodejs-22.14.0.drv-1/node-v22.14.0/test/parallel/test-runner-complex-dependencies.mjs
nodejs> out/Release/node --expose-internals /private/tmp/nix-build-nodejs-22.14.0.drv-1/node-v22.14.0/test/parallel/test-watch-file-shared-dependency.mjs
```
