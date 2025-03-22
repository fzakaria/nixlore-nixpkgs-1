From: "ngn999" <ngn999@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: beam27Packages.elixir : mix help failed
Date: Sat, 22 Mar 2025 07:36:25 +0000
Message-ID: <392024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/392024
X-GitHub-Login: ngn999
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

mix help

15:25:16.588 [error] beam/beam_load.c(583): Error loading function 'Elixir.Mix.Tasks.Hex.Organization':auth/2: op init y:
  please re-compile this module with an Erlang/OTP 27 compiler or update your Erlang/OTP version

15:25:16.588 [error] beam/beam_load.c(583): Error loading function 'Elixir.Mix.Tasks.Hex.Owner':add_owner/4: op init y:
  please re-compile this module with an Erlang/OTP 27 compiler or update your Erlang/OTP version

15:25:16.589 [error] beam/beam_load.c(583): Error loading function 'Elixir.Mix.Tasks.Hex.Registry':build/2: op init y:
  please re-compile this module with an Erlang/OTP 27 compiler or update your Erlang/OTP version

15:25:16.589 [error] beam/beam_load.c(583): Error loading function 'Elixir.Mix.Tasks.Hex.Info':format_releases/2: op allocate_zero u u:
  please re-compile this module with an Erlang/OTP 27 compiler or update your Erlang/OTP version

### Steps to reproduce

https://github.com/user-attachments/assets/a90602c0-0985-4e3c-8e2b-ad73755d8733

### Expected behaviour

`mix help` should print normal info.

### Screenshots

_No response_

### Relevant log output
```console

```
### Additional context

`beam26Packages.elixir` works.

### System metadata

 - system: `"aarch64-darwin"`
 - host os: `Darwin 24.3.0, macOS 15.3.2`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.24.11`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/store/dbg8dsy231ckdqdz6hjwzmp9cfa6bfqf-source`

### Notify maintainers

@ankhers @Sgiath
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
GitHub: https://github.com/NixOS/nixpkgs/issues/392024
