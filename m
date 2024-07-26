From: "agj" <agj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nodejs: use ninja for build
Date: Fri, 26 Jul 2024 04:05:15 +0000
Message-ID: <327653.c2251926462@nixpkgs.nixlore.dev>
In-Reply-To: <327653@nixpkgs.nixlore.dev>
References: <327653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327653#issuecomment-2251926462
X-GitHub-Login: agj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Coming in from [here](https://github.com/NixOS/nixpkgs/issues/326150#issuecomment-2245404475). Trying to build Node 20 using this PR's branch in macOS Monterey I got a build taking 14 hours and with [this 34k+ lines log](https://gist.github.com/agj/b386d3820a3fa8e3eb643dd49581f41d). But here's the last few lines:

```
Failed tests:
out/Release/node /private/tmp/nix-build-nodejs-20.15.1.drv-0/node-v20.15.1/test/parallel/test-fs-readv.js
out/Release/node /private/tmp/nix-build-nodejs-20.15.1.drv-0/node-v20.15.1/test/parallel/test-fs-readv-sync.js
make: *** [Makefile:553: test-ci-js] Error 1
```
