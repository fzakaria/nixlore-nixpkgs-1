From: "AkinoKaede" <AkinoKaede@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nodejs_23: build failure
Date: Sun, 20 Apr 2025 02:48:00 +0000
Message-ID: <400234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/400234
X-GitHub-Login: AkinoKaede
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (24.11)

### Describe the bug

The unit tests failed to run when building NodeJS 23.

### Steps to reproduce

Just run
```bash
nix-shell -p nodejs_23
```
### Expected behaviour

Success to build it.

### Screenshots

_No response_

### Relevant log output
```console
Failed tests:
out/Release/node --test-reporter=./test/common/test-error-reporter.js --test-reporter-destination=stdout /private/tmp/nix-build-nodejs-23.11.0.drv-0/node-v23.11.0/test/p>
out/Release/node --test-reporter=./test/common/test-error-reporter.js --test-reporter-destination=stdout /private/tmp/nix-build-nodejs-23.11.0.drv-0/node-v23.11.0/test/p>
out/Release/node --test-reporter=./test/common/test-error-reporter.js --test-reporter-destination=stdout /private/tmp/nix-build-nodejs-23.11.0.drv-0/node-v23.11.0/test/p>
out/Release/node --test-reporter=./test/common/test-error-reporter.js --test-reporter-destination=stdout /private/tmp/nix-build-nodejs-23.11.0.drv-0/node-v23.11.0/test/p>
out/Release/node --test-reporter=./test/common/test-error-reporter.js --test-reporter-destination=stdout /private/tmp/nix-build-nodejs-23.11.0.drv-0/node-v23.11.0/test/p>
out/Release/node --test-reporter=./test/common/test-error-reporter.js --test-reporter-destination=stdout /private/tmp/nix-build-nodejs-23.11.0.drv-0/node-v23.11.0/test/p>
out/Release/node --test-reporter=./test/common/test-error-reporter.js --test-reporter-destination=stdout /private/tmp/nix-build-nodejs-23.11.0.drv-0/node-v23.11.0/test/p>
out/Release/node --test-reporter=./test/common/test-error-reporter.js --test-reporter-destination=stdout /private/tmp/nix-build-nodejs-23.11.0.drv-0/node-v23.11.0/test/p>
out/Release/node --test-reporter=./test/common/test-error-reporter.js --test-reporter-destination=stdout /private/tmp/nix-build-nodejs-23.11.0.drv-0/node-v23.11.0/test/p>
out/Release/node --test-reporter=./test/common/test-error-reporter.js --test-reporter-destination=stdout /private/tmp/nix-build-nodejs-23.11.0.drv-0/node-v23.11.0/test/p>
out/Release/node --test-reporter=./test/common/test-error-reporter.js --test-reporter-destination=stdout /private/tmp/nix-build-nodejs-23.11.0.drv-0/node-v23.11.0/test/p>
out/Release/node --test-reporter=./test/common/test-error-reporter.js --test-reporter-destination=stdout /private/tmp/nix-build-nodejs-23.11.0.drv-0/node-v23.11.0/test/p>
out/Release/node --test-reporter=./test/common/test-error-reporter.js --test-reporter-destination=stdout /private/tmp/nix-build-nodejs-23.11.0.drv-0/node-v23.11.0/test/a>
out/Release/node --test-reporter=./test/common/test-error-reporter.js --test-reporter-destination=stdout /private/tmp/nix-build-nodejs-23.11.0.drv-0/node-v23.11.0/test/p>
out/Release/node --test-reporter=./test/common/test-error-reporter.js --test-reporter-destination=stdout /private/tmp/nix-build-nodejs-23.11.0.drv-0/node-v23.11.0/test/p>
out/Release/node --test-reporter=./test/common/test-error-reporter.js --test-reporter-destination=stdout /private/tmp/nix-build-nodejs-23.11.0.drv-0/node-v23.11.0/test/p>
out/Release/node --test-reporter=./test/common/test-error-reporter.js --test-reporter-destination=stdout /private/tmp/nix-build-nodejs-23.11.0.drv-0/node-v23.11.0/test/p>
out/Release/node --test-reporter=./test/common/test-error-reporter.js --test-reporter-destination=stdout /private/tmp/nix-build-nodejs-23.11.0.drv-0/node-v23.11.0/test/p>
out/Release/node --tls-max-v1.3 --test-reporter=./test/common/test-error-reporter.js --test-reporter-destination=stdout /private/tmp/nix-build-nodejs-23.11.0.drv-0/node->
out/Release/node --test-reporter=./test/common/test-error-reporter.js --test-reporter-destination=stdout /private/tmp/nix-build-nodejs-23.11.0.drv-0/node-v23.11.0/test/p>
out/Release/node --test-reporter=./test/common/test-error-reporter.js --test-reporter-destination=stdout /private/tmp/nix-build-nodejs-23.11.0.drv-0/node-v23.11.0/test/p>
make: *** [Makefile:581: test-ci-js] Error 1
```
### Additional context

It has also failed to build on Hydra.
<https://hydra.nixos.org/build/294468001#tabs-summary>

### System metadata

 - system: `"aarch64-darwin"`
 - host os: `Darwin 24.3.0, macOS 15.3.2`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.24.12`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/store/k1k0r36d57n907z0x0a9fvhrhl63wkm3-source`

### Are you using nix-darwin?

Yes, I am using nix-darwin.

### Notify maintainers

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+darwin%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/400234
