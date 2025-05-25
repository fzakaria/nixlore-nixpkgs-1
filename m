From: "LeCalicot" <LeCalicot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: lxqt.pcmanfm-qt: Version mismatch or app is not called properly
Date: Sun, 25 May 2025 19:38:22 +0000
Message-ID: <410905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/410905
X-GitHub-Login: LeCalicot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Previous Stable (24.11)

### Describe the bug

It seems that pcmanfm-qt call back the system version instead of opening itself.

I'm using Lubuntu 22.04 + Home-Manager

The version of the package when launched from the command line is `2.1.0` (even though it should be 2.2.0) but when I check the version within the app, it still display version 0.17.0 (which corresponds to the version installed on Lubuntu 22.04).

### Steps to reproduce

- Build the package
- check the version from the terminal
- launch pcmanfm-qt from the command line by pointing directly to the binary
- check the version from inside the app

### Expected behaviour

I should get the latest version of pcmanfm-qt, i.e. the 2.2.0

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

I'm rather new to Nix.

I have 2 computers:
- One with Lubuntu 22.04, pcmanfm-qt version 0.17.0
- One with Lubuntu 24.04, pcmanfm-qt version 1.4.1

On the first one, when I open pcmanfm-qt, the version in the app is 0.17. On the second computer, the version displayed in the app is 1.4.1. Both tell me that the version is 2.1.0 when I run `/home/luc/.nix-profile/bin/pcmanfm-qt -v`.

So it looks like the system pcmanfm-qt is called instead.

I have this issue only with pcmanfm-qt. For instance, lxqt.qterminal is fine, and the opened version is correct.


### System metadata

```
- system: `"x86_64-linux"`
 - host os: `Linux 6.2.0-32-generic, Ubuntu, 22.04.5 LTS (Jammy Jellyfish), nobuild`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Determinate Nix 3.5.2) 2.28.3`
 - nixpkgs: `/nix/store/04bywqz2ys8xscpg7nmmw8ykf3fasgqc-source`
 ``

### Notify maintainers

@romildo 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/410905
