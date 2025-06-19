From: "shaunkh" <shaunkh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: pythonPackages.ckzg: build failing on NixOS
Date: Thu, 19 Jun 2025 01:58:26 +0000
Message-ID: <418026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/418026
X-GitHub-Login: shaunkh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

When building web3py for a devshell on NixOS, getting this error:

```
error: builder for '/nix/store/f0lkh4vc5x6170w2vxp9c97v7br7hd6g-python3.12-ckzg-2.1.1.drv' failed with exit code 1;
       last 16 log lines:
       > Sourcing python-remove-tests-dir-hook
       > Sourcing python-catch-conflicts-hook.sh
       > Sourcing python-remove-bin-bytecode-hook.sh
       > Sourcing wheel setup hook
       > Using wheelUnpackPhase
       > Sourcing pypa-install-hook
       > Using pypaInstallPhase
       > Sourcing python-imports-check-hook.sh
       > Using pythonImportsCheckPhase
       > Sourcing python-namespaces-hook
       > Sourcing python-catch-conflicts-hook.sh
       > Running phase: unpackPhase
       > Executing wheelUnpackPhase
       > Finished executing wheelUnpackPhase
       > Running phase: patchPhase
       > substitute(): ERROR: file 'src/Makefile' does not exist
       For full logs, run:
         nix log /nix/store/f0lkh4vc5x6170w2vxp9c97v7br7hd6g-python3.12-ckzg-2.1.1.drv
error: 1 dependencies of derivation '/nix/store/aw7lzqlv5mqqka9sas5288rh6qnp2bw1-python3-3.12.10-env.drv' failed to build
error: 1 dependencies of derivation '/nix/store/mc48rpi1gyph8wbzi4yxyxlpsyyz5vxs-nix-shell-env.drv' failed to build
```

### Steps to reproduce

Create a devShell in a flake for FastAPI python project with Web3.py and try to build the project. 

### Expected behaviour

Build was supposed to succeed and immediately get put into the development shell

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.32, NixOS, 25.11 (Xantusia), 25.11.20250607.3e3afe5`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.3`
 - channels(root): `"home-manager, nixos"`

### Notify maintainers



---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/418026
