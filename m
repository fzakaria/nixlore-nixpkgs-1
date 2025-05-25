From: "rastarr" <rastarr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: krusader: file associations missing
Date: Sun, 25 May 2025 11:29:11 +0000
Message-ID: <410767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/410767
X-GitHub-Login: rastarr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

I’m using the Krusader file manager v2.9.0, under 25.11 unstable 
Now, for some reason, my file associations configured in xdg no longer seem to work and Krusader no longer has an ‘Open With’ option either.  

I did notice when running 24.11 unstable, the same version had this problem and i needed to use the stable branch. I presume the 24.11 unstable version was rolled over in to nix v25 hence this issue.

### Steps to reproduce

umm, install under either 25.05 or 25.11 and try to open a file (such as an .mp4) that has file associations configured and you'll always be asked to choose a program to open it.
Also 'Open With' dialogue option is also missing

### Expected behaviour

file associations should allow double-clicking a file and the expected program should open it

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

` - system: `"x86_64-linux"`
 - host os: `Linux 6.14.7, NixOS, 25.11 (Xantusia), 25.11.20250520.2795c50`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.3`
 - nixpkgs: `/nix/store/p893dkrzm5rxvhnqh092prgi1a7dzmcy-source``

### Notify maintainers

@awwpotato 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/410767
