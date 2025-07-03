From: "chungyinleo" <chungyinleo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: jellyfin-tui: versionCheckPhase failed
Date: Thu, 03 Jul 2025 03:19:00 +0000
Message-ID: <421967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/421967
X-GitHub-Login: chungyinleo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

versionCheckPhase failed



### Steps to reproduce

Install `jellyfin-tui` on aarch64-darwin

### Expected behaviour

Installed without problem

### Screenshots

_No response_

### Relevant log output

```console
Running phase: installCheckPhase
@nix { "action": "setPhase", "phase": "installCheckPhase" }
Executing versionCheckPhase
Did not find version 1.2.1 in the output of the command /nix/store/lrkyavfff9mh6va05w2p871ibl1rklxq-jellyfin-tui-1.2.1/bin/jellyfin-tui --version
Failed to open lock file: No such file or directory (os error 2)
```

### Additional context

However, the package did build, and manually running `/nix/store/lrkyavfff9mh6va05w2p871ibl1rklxq-jellyfin-tui-1.2.1/bin/jellyfin-tui --version`, the output is `jellyfin-tui 1.2.1 (libmpv 2.2 131074)`

It also ran fine from the nix store

### System metadata

 - system: `"aarch64-darwin"`
 - host os: `Darwin 24.5.0, macOS 15.5`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.28.4`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/store/jd4winwrh5h05z0awh233z9daglgyfx1-source`


### Are you using nix-darwin?

Yes, I am using nix-darwin.

### Notify maintainers



---
@GKHWB 
**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+darwin%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/421967
