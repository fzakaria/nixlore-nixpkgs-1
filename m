From: "rhoriguchi" <rhoriguchi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: nodejs_22 on darwin
Date: Mon, 08 Dec 2025 23:28:21 +0000
Message-ID: <350410.c3629471118@nixpkgs.nixlore.dev>
In-Reply-To: <350410@nixpkgs.nixlore.dev>
References: <350410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/350410#issuecomment-3629471118
X-GitHub-Login: rhoriguchi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm seeing some more failed tests on latest unstable https://github.com/NixOS/nixpkgs/commit/f61125a668a320878494449750330ca58b78c557 

```
 - system: `"aarch64-darwin"`
 - host os: `Darwin 24.6.0, macOS 15.6.1`
```

```
Failed tests:
out/Release/node --test-reporter=./test/common/test-error-reporter.js --test-reporter-destination=stdout /private/tmp/nix-build-nodejs-22.21.1.drv-0/node-v22.21.1/test/parallel/test-fs-stat-bigint.js
out/Release/node --test-reporter=./test/common/test-error-reporter.js --test-reporter-destination=stdout /private/tmp/nix-build-nodejs-22.21.1.drv-0/node-v22.21.1/test/parallel/test-inspector-ip-detection.js
out/Release/node --expose-gc --test-reporter=./test/common/test-error-reporter.js --test-reporter-destination=stdout /private/tmp/nix-build-nodejs-22.21.1.drv-0/node-v22.21.1/test/parallel/test-net-connect-memleak.js
out/Release/node --test-reporter=./test/common/test-error-reporter.js --test-reporter-destination=stdout /private/tmp/nixbuild-nodejs-22.21.1.drv-0/node-v22.21.1/test/parallel/test-dgram-udp6-link-local-address.js
```

Here is the build output: [logs.txt](https://github.com/user-attachments/files/24043070/logs.txt)
