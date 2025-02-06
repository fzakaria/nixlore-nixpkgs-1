From: "schoettl" <schoettl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: bookstack: themes folder is not exposed to /var/lib/bookstack
Date: Thu, 06 Feb 2025 20:01:08 +0000
Message-ID: <379899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/379899
X-GitHub-Login: schoettl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

nixos 24.11

### Describe the bug

There is this `theme` folder in bookstack to customize the view by overriding php files.
https://github.com/BookStackApp/BookStack/blob/development/dev/docs/visual-theme-system.md
This folder does not exist in `/var/lib/bookstack` but should be in order to customize bookstack.

### Steps to reproduce

`sudo ls /var/lib/bookstack/`

### Expected behaviour

should list the themes folder.

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.69, NixOS, 24.11 (Vicuna), 24.11.713477.ae584d90cbd0`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.11`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`


### Notify maintainers

@ymarkus 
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
GitHub: https://github.com/NixOS/nixpkgs/issues/379899
