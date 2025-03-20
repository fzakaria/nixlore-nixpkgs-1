From: "sceptri" <sceptri@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ANTs: .sh commands do not work
Date: Thu, 20 Mar 2025 12:16:04 +0000
Message-ID: <391554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/391554
X-GitHub-Login: sceptri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

When using ANTs (e.g. `nix-shell -p ants`), the non .sh commands work seemingly fine, but `.sh` throw an error:

```bash
[nix-shell:~]$ antsRegistrationSyNQuick.sh 
/nix/store/gq9f8s768a70y0mzjbk4bj73mh9j41im-ANTs-2.5.4/bin/.antsRegistrationSyNQuick.sh-wrapped: line 113: basename: command not found
/nix/store/gq9f8s768a70y0mzjbk4bj73mh9j41im-ANTs-2.5.4/bin/.antsRegistrationSyNQuick.sh-wrapped: line 113: basename: command not found
/nix/store/gq9f8s768a70y0mzjbk4bj73mh9j41im-ANTs-2.5.4/bin/.antsRegistrationSyNQuick.sh-wrapped: line 113: cat: command not found
```

### Steps to reproduce

1. add ANTs to environment (`nix-shell -p ants`)
2. run e.g. `antsRegistrationSyNQuick.sh`

### Expected behaviour

It runs (and prints help for example)

### Screenshots

_No response_

### Relevant log output

```console
/nix/store/gq9f8s768a70y0mzjbk4bj73mh9j41im-ANTs-2.5.4/bin/.antsRegistrationSyNQuick.sh-wrapped: line 113: basename: command not found
/nix/store/gq9f8s768a70y0mzjbk4bj73mh9j41im-ANTs-2.5.4/bin/.antsRegistrationSyNQuick.sh-wrapped: line 113: basename: command not found
/nix/store/gq9f8s768a70y0mzjbk4bj73mh9j41im-ANTs-2.5.4/bin/.antsRegistrationSyNQuick.sh-wrapped: line 113: cat: command not found
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.13.1, NixOS, 24.11 (Vicuna), 24.11.714127.f5a32fa27df9`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.12`
 - channels(root): `"home-manager-24.11.tar.gz, nixos-24.11, nixos-hardware, nixos-unstable"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

### Notify maintainers

@bcdarwin 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/391554
