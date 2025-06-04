From: "cterence" <cterence@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: bruno
Date: Wed, 04 Jun 2025 08:16:06 +0000
Message-ID: <413836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/413836
X-GitHub-Login: cterence
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Steps to reproduce

Run `nix-build -A bruno` on the `nixos-unstable` branch

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/299121462/nixlog/5

### Relevant log output

```console
Running phase: unpackPhase
unpacking source archive /nix/store/syj5md6f7wmsfw2ri5lj8536787dwbm6-source
source root is source
Running phase: patchPhase
/nix/store/aq801xbgs98nxx3lckrym06qfvl8mfsf-stdenv-linux/setup: line 277: jq: command not found
/nix/store/aq801xbgs98nxx3lckrym06qfvl8mfsf-stdenv-linux/setup: line 277: sponge: command not found
```

### Additional context

The `bruno-2.4.0-npm-deps` derivation is the failing element of the build.

### System metadata

 - system: `"x86_64-linux"`                             
 - host os: `Linux 6.14.5, NixOS, 25.11 (Xantusia), 25.11.20250531.910796c`                                      
 - multi-user?: `yes`
 - sandbox: `yes`                                        
 - version: `nix-env (Nix) 2.28.3`                       
 - nixpkgs: `/nix/store/dax78flrvcdir20swzlcm64va09nh5x8-source`

### Notify maintainers

@gepbird @kashw2 @lucasew @mattpolzin @redyf @water-sucks 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/413836
