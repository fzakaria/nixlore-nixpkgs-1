From: "thomasschafer" <thomasschafer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: scooter: missing builds for some platforms
Date: Fri, 21 Feb 2025 12:04:22 +0000
Message-ID: <383908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/383908
X-GitHub-Login: thomasschafer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

Hi, `scooter` is listed as being available on 5 platforms:
- [aarch64-darwin](https://hydra.nixos.org/job/nixos/trunk-combined/nixpkgs.scooter.aarch64-darwin)
- [aarch64-linux](https://hydra.nixos.org/job/nixos/trunk-combined/nixpkgs.scooter.aarch64-linux)
- [i686-linux](https://hydra.nixos.org/job/nixos/trunk-combined/nixpkgs.scooter.i686-linux)
- [x86_64-darwin](https://hydra.nixos.org/job/nixos/trunk-combined/nixpkgs.scooter.x86_64-darwin)
- [x86_64-linux](https://hydra.nixos.org/job/nixos/trunk-combined/nixpkgs.scooter.x86_64-linux)

However, for `aarch64-darwin`, `i686-linux` and `x86_64-darwin`, I see the error

> This job is not a member of the latest evaluation of its jobset. This means it was removed or had an evaluation error.

Apologies in advance as I don't have a great grasp of Nix/Nixpkgs yet, but could anyone point me to the relevant logs or anything I could use to help debug this? I can build `scooter` fine locally with `cargo` on my `aarch64-darwin` machine, so I'm not sure what the issue is here. I have also pulled down the `nixpkgs` repo (again on my darwin machine) and run `nix-build -A scooter` and I don't see any errors.

### Steps to reproduce

Please see the links I shared above

### Expected behaviour

I'd expect `scooter` to build successfully on all platforms

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

n/a

### Notify maintainers

@felixzieger 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/383908
