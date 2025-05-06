From: "ahbrosha" <ahbrosha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Virtualbox guest additions support for aarch64
Date: Tue, 06 May 2025 20:07:58 +0000
Message-ID: <404735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/404735
X-GitHub-Login: ahbrosha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (24.11)

### Describe the bug

Enabling `virtualisation.virtualbox.guest.enable` on aarch64 leads to an error, due to:
https://github.com/NixOS/nixpkgs/blob/89140b70abfdc4c22481776e1c9df92fb631b173/nixos/modules/virtualisation/virtualbox-guest.nix#L105-L110

### Steps to reproduce

1. Run NixOS on aarch64-linux.
2. Set the `virtualisation.virtualbox.guest.enable` option.
3. Observe the failure.

### Expected behaviour

aarch64-linux support

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

 - system: `"aarch64-linux"`
 - host os: `Linux 6.6.75, NixOS, 24.11 (Vicuna), 24.11.714063.fecfeb863283`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.12`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

### Notify maintainers

@FriedrichAltheide @bjornfor 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/404735
