From: "M4RC3L05" <M4RC3L05@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: youtube-music: No audio while playing
Date: Tue, 04 Feb 2025 23:35:49 +0000
Message-ID: <379442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/379442
X-GitHub-Login: M4RC3L05
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

Currently when playing any song from youtube-music app there is no sound.

### Steps to reproduce

1. Open the youtube-music app
2. Play any song

### Expected behaviour

I would expect sound while playing

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

I have tried with the app image version from https://github.com/th-ch/youtube-music/releases and it works, there is sound while playing, but not with nix version.
I also thought it could be the nixgl wrapper i use with home manager on it, but after removing them this issue still happens.

### System metadata

```sh
 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.12-1-lts, EndeavourOS, noversion, rolling`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.25.5`
 - nixpkgs: `/home/main/.nix-defexpr/channels/nixpkgs`
```

### Notify maintainers

- @aacebedo 
- @SuperSandro2000 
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
GitHub: https://github.com/NixOS/nixpkgs/issues/379442
