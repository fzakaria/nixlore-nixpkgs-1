From: "kqvanity" <kqvanity@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: aria2p: error launching: aria2p fails to launch
Date: Sun, 22 Jun 2025 18:34:51 +0000
Message-ID: <419056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/419056
X-GitHub-Login: kqvanity
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Previous Stable (24.11)

### Describe the bug

When I try to launch aria2p, I get the erorr message

```bash
aria2p The top-interface dependencies are not installed. Try running `pip install aria2p[tui]` to install them.
```

### Steps to reproduce

- Install aria2p
- Enable aria2c rpc server
- Try to launch aria2p
- It exits promptly and prints out that error message

### Expected behaviour

The aria2p top-like interface to launch properly

### Screenshots

![Image](https://github.com/user-attachments/assets/1d569c19-94ec-491e-be08-de4274e84576)

### Relevant log output

```console

```

### Additional context

It launches perfectly fine `python3 -m venv` & bash (zsh is funky for some reason)



### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.88, NixOS, 24.11 (Vicuna), 24.11.20250502.bf3287d`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.14`
 - channels(root): `"nixos-24.11"`
 - nixpkgs: `/nix/store/f2rpl7fcvv9r0rbbdhwcisr98s5925a5-source`


### Notify maintainers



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
GitHub: https://github.com/NixOS/nixpkgs/issues/419056
