From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: gnat
Date: Mon, 02 Jun 2025 17:47:13 +0000
Message-ID: <413309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/413309
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

staging-next (#412425)

### Steps to reproduce

Fails to build on Hydra, for x86_64-linux (gnat 12, 13, 14, 15) and aarch64-linux (gnat 14, 15).

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/298645878, https://hydra.nixos.org/build/298645860, https://hydra.nixos.org/build/298645968, https://hydra.nixos.org/build/298646054, https://hydra.nixos.org/build/298645986, https://hydra.nixos.org/build/298646036

### Relevant log output

```console
/build/build/./gcc/xgcc -B/build/build/./gcc/  -xc -nostdinc /dev/null -S -o /dev/null -fself-test=../../gcc-14.3.0/gcc/testsuite/selftests
/build/build/./gcc/cc1: error while loading shared libraries: libisl.so.19: cannot open shared object file: No such file or directory
```

### Additional context

_No response_

### System metadata

Hydra

### Notify maintainers

@Synthetica9 @vcunat @Ericson2314 @Synthetica9 @vcunat @Ericson2314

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
GitHub: https://github.com/NixOS/nixpkgs/issues/413309
