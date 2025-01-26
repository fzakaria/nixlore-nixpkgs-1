From: "mhpierre" <mhpierre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: mpi: doesn't provide mpiexec/mpirun on Nixpkgs-24.11
Date: Sun, 26 Jan 2025 12:16:27 +0000
Message-ID: <376951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/376951
X-GitHub-Login: mhpierre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (24.11)

### Describe the bug

Hi,


I was trying to install `petsc` from Nixpkgs 24.11 and the configuration fails because `mpiexec` cannot be found.
Indeed I found that the `mpi` packages from Nixpkgs 24.11 doesn't seem to provide `mpiexec`, `mpirun` and `oshrun`, whereas they are provided in Unstable (see below screen capture, top is from Nixpkgs 24.11, bottom from Unstable).
System is `aarch64-darwin`, if it is of any relevance.

![Image](https://github.com/user-attachments/assets/72c89038-7199-4d48-8cd6-c758c22389c2)

### Steps to reproduce

- Install `petsc` from Nixpkgs-24.11 (on `aarch64-darwin`)
or
- Start a nix shell with `mpi` from Nixpkgs-24.11 and see that `mpiexec` is not there (on `aarch64-darwin`)

### Expected behaviour

`mpiexec` is provided by the `mpi` package.

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

 - system: `"aarch64-darwin"`
 - host os: `Darwin 24.1.0, macOS 15.1.1`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.19.2`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`

### Notify maintainers


---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)
@markuskowa 
@doronbehar 

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/376951
