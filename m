From: "beeb" <beeb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: localstack
Date: Mon, 10 Feb 2025 06:56:30 +0000
Message-ID: <380828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/380828
X-GitHub-Login: beeb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Steps to reproduce

`nix shell nixpkgs#localstack` fails with `Missing dependencies: plux>=1.12`

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/288358046

### Relevant log output

```console
error: builder for '/nix/store/73p2sd4hrsvb228a1p0z7qb7887rl2qs-python3.12-localstack-ext-4.0.3.drv' failed with exit code 1;
       last 10 log lines:
       > writing top-level names to localstack_ext.egg-info/top_level.txt
       > writing entry points to localstack_ext.egg-info/entry_points.txt
       > reading manifest file 'localstack_ext.egg-info/SOURCES.txt'
       > reading manifest template 'MANIFEST.in'
       > warning: no previously-included files found matching 'tests/**'
       > warning: no previously-included files found matching '.test_durations'
       > writing manifest file 'localstack_ext.egg-info/SOURCES.txt'
       >
       > ERROR Missing dependencies:
       >  plux>=1.12
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.8.0-52-generic, Ubuntu, 24.04.1 LTS (Noble Numbat), nobuild`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.19.2`
 - nixpkgs: `/nix/store/m4wcdchjxw2fdyzjp8i6irpc613pchkr-source`

### Notify maintainers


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
GitHub: https://github.com/NixOS/nixpkgs/issues/380828
