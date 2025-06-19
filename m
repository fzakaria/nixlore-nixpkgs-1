From: "acarroz" <acarroz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: kdePackages.kasts: fails to launch on x86_64-linux
Date: Thu, 19 Jun 2025 20:17:56 +0000
Message-ID: <418253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/418253
X-GitHub-Login: acarroz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.05)

### Describe the bug

After Kasts downloads some episodes, it crashes on launch. Deleting the downloaded episode files fixes this, but then nothing can be played or downloaded.

### Steps to reproduce

1. Start Kasts.
2. Subscribe to any podcast.
3. Download an episode.
4. If Kasts does not immediately crash, on the next launch it will.

### Expected behaviour

Kasts should launch and play the episodes normally.

### Screenshots

_No response_

### Relevant log output

```console
qt.multimedia.symbolsresolver: Couldn't load pipewire-0.3 library
qt.multimedia.symbolsresolver: Couldn't resolve pipewire-0.3 symbols
Database version 11
KCrash: Application '.kasts-wrapped' crashing... crashRecursionCounter = 2
Segmentation fault (core dumped)
```

### Additional context

Also tested in unstable, with the same result.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.33, NixOS, 25.05 (Warbler), 25.05.804219.36ab78dab7da`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.3`
 - channels(root): `"nixos-25.05, nixos-unstable"`
 - nixpkgs: `/nix/store/g1gz2fc8zwbw4lj2hxkia85m5qpwfgmc-nixos-25.05/nixos`

### Notify maintainers

@ilya-fedin @K900 @LunNova @mjm @NickCao @SuperSandro2000 @ttuegel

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
GitHub: https://github.com/NixOS/nixpkgs/issues/418253
