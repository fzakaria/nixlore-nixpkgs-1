From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: immich
Date: Sun, 02 Mar 2025 15:07:41 +0000
Message-ID: <386396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/386396
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Steps to reproduce

1. Build `immich`
2. `immich-geodata` fails due to hash mismatch

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/291276749

### Relevant log output

```console
error: hash mismatch in fixed-output derivation '/nix/store/5fjlzkfnwnzylvlphji156kzqwqgy0bz-immich-geodata.drv':
        likely URL: (unknown)
         specified: sha256-ACwhGe9506EIlClEVAj0yjy8PcooMscuLgZBjI2xWa8=
            got:    sha256-hCnM/JjRMYolv6k8vxK3kwn6XCnUJxv/xSo2w8CWpHM=
```

### Additional context

Also tried running `pkgs/by-name/im/immich/update.sh`, it does not update the hash automatically, because it thinks immich is already up-to-date.

### System metadata

built on `master` (4dd843d2acb147fc0741386d6382d00877545276)

### Notify maintainers

@dotlambda @jvanbruegge @Scrumplex @titaniumtown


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
GitHub: https://github.com/NixOS/nixpkgs/issues/386396
