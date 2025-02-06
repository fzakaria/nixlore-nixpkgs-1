From: "Supergamer1337" <Supergamer1337@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: plex-desktop: Unable to utilize hardware acceleration for decoding
Date: Thu, 06 Feb 2025 11:31:15 +0000
Message-ID: <379807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/379807
X-GitHub-Login: Supergamer1337
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

When playing a video, hardware decoding does not engage, even though it is supported by my hardware. In my case it is a Intel Core i7-1360P (laptop CPU). This works fine when running the flatpak version of the package instead, and inside my web browser. Therefore I expect it to be a package error rather than a configuration error.

### Steps to reproduce

Open Plex Desktop, and play a video that should use hardware decoding, and notice that the CPU usage spikes. In my case this is on a laptop intel GPU from the 13th gen, but it may well affect others.

### Expected behaviour

Hardware decoding should engage, and not make the CPU usage spike.

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.12, NixOS, 25.05 (Warbler), 25.05.20250204.799ba5b`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.12`
 - nixpkgs: `/nix/store/k8nkf470zpidpa5nh76lh2x6rxfzpwa4-source`

### Notify maintainers

@detroyejr 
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
GitHub: https://github.com/NixOS/nixpkgs/issues/379807
