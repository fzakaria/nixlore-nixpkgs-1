From: "spiage" <spiage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: terraform-1.11.4 after 9bd1801
Date: Wed, 09 Apr 2025 23:03:43 +0000
Message-ID: <397515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/397515
X-GitHub-Login: spiage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Master

### Steps to reproduce

terraform build failed at nixpkgs/master

### Can Hydra reproduce this build failure?

Please select the Hydra Status.

### Link to Hydra build job

_No response_

### Relevant log output

```console
error: builder for '/nix/store/8inzpiabcll8y3pqfxs6y6g6hz0mkgwi-terraform-1.11.4-go-modules.drv' failed with exit code 1;
       last 11 log lines:
       > Running phase: unpackPhase
       > unpacking source archive /nix/store/gdyav90ydawwh4bfwyfx0jwvv1fdqkbr-source
       > source root is source
       > Running phase: patchPhase
       > applying patch /nix/store/8b4x2s2xw5palzq9nwqszsp08855s71a-provider-path-0_15.patch
       > patching file internal/command/init.go
       > Running phase: updateAutotoolsGnuConfigScriptsPhase
       > Running phase: configurePhase
       > Running phase: buildPhase
       > go: error loading go.mod:
       > go.mod:9: unknown godebug "tlskyber"
       For full logs, run:
         nix log /nix/store/8inzpiabcll8y3pqfxs6y6g6hz0mkgwi-terraform-1.11.4-go-modules.drv
error: 1 dependencies of derivation '/nix/store/j4m8sl19svkjpxi1012hk0n8w5jwddnk-terraform-1.11.4.drv' failed to build
```

### Additional context

_No response_

### System metadata

❯ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.13.10, NixOS, 25.05 (Warbler), 25.05.20250409.288383d`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.1`
 - channels(root): `""`
 - nixpkgs: `/nix/store/6c27f4fkrhhw82s62fkap57acsjsfhph-source`

### Notify maintainers

@Chili-Man
@kalbasit
@timstott
@zimbatm
@zowoq
@techknowlogick
@qjoly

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
GitHub: https://github.com/NixOS/nixpkgs/issues/397515
