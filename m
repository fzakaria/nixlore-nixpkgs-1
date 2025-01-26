From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: pkgsLLVM.nodejs
Date: Sun, 26 Jan 2025 05:43:31 +0000
Message-ID: <376886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/376886
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Steps to reproduce

1. Build `pkgsLLVM.nodejs`

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

N/A

### Relevant log output

```console
[319/2052] LINK overlapped-checker
FAILED: overlapped-checker
aarch64-unknown-linux-gnu-clang -pthread -rdynamic -o overlapped-checker -Wl,--start-group obj/test/overlapped-checker/overlapped-checker.main_unix.o  -L/nix/store/v5qd1ma3lzp6i248j1ndgkxa4npzql6z-zlib-aarch64-unknown-linux-gnu-1.3.1/lib -lz -L/nix/store/9h99gxap07iy7yr6zas1y9678zl77rbx-libuv-aarch64-unknown-linux-gnu-1.49.2/lib -luv -L/nix/store/pf3l57j80nqps1fh8jv8y2101zdnglc1-sqlite-aarch64-unknown-linux-gnu-3.47.0/lib -lsqlite3 -L/nix/store/afbh7n7r74jf54cwkmz9rz7w9phnnf4a-openssl-aarch64-unknown-linux-gnu-3.3.2/lib -lcrypto -lssl -L/nix/store/naa6vqmb51z385r44dpmk4lz3cxicwpf-icu4c-aarch64-unknown-linux-gnu-74.2/lib -licui18n -licuuc -licudata -latomic -Wl,--end-group
aarch64-unknown-linux-gnu-ld: error: unable to find library -latomic
clang: error: linker command failed with exit code 1 (use -v to see invocation)
```

### Additional context

_No response_

### System metadata

 - system: `"aarch64-linux"`
 - host os: `Linux 6.6.67, NixOS, 24.11 (Vicuna), 24.11.20241225.4005c3f`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.10`
 - nixpkgs: `/nix/store/smgkshm3r00a4rl7gw5ymgfqsd2k573l-source`

### Notify maintainers

@aduh95 

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+build+failure%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/376886
