From: "ericswpark" <ericswpark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: obsidian: icon doesn't show up on KDE taskbar until opened
Date: Sat, 22 Mar 2025 19:19:00 +0000
Message-ID: <392182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/392182
X-GitHub-Login: ericswpark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

On the KDE taskbar, the Obsidian icon doesn't show when closed:

![Image](https://github.com/user-attachments/assets/44f60a26-292f-40cd-b692-cb9c42ea346e)

It does show when the program is opened:

![Image](https://github.com/user-attachments/assets/f4b56e5e-47c6-4480-9fa4-7dc025b0eb2c)

Thought this was possibly related to #354644 but from what I can tell the Obsidian Nix package file already does the icon size conversion:

https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/ob/obsidian/package.nix#L88-L91



### Steps to reproduce

Install the Obsidian package and pin to the taskbar on KDE

### Expected behaviour

The icon should show at all times

### Screenshots

(Please refer to screenshots in context above!)

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.13.7, NixOS, 25.05 (Warbler), 25.05.20250319.a84ebe2`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.12`
 - channels(root): `"nixos-24.05"`
 - nixpkgs: `/nix/store/1728d3jg85mkz2w2cvk6vi74i30fn6x7-source`


### Notify maintainers

@atila
@conradmearns
@zaninime
@qbit
@kashw2
@w-lfchen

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
GitHub: https://github.com/NixOS/nixpkgs/issues/392182
