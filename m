From: "sjau" <sjau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Guacamole: Support for protocol "rdp" is not installed
Date: Fri, 04 Apr 2025 03:46:28 +0000
Message-ID: <395919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/395919
X-GitHub-Login: sjau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

Since the switch to freerdp3 guacamole isn't working anymore for rdp on current Unstable.

Reverting back to commit 58e181f44980d2170538ba1cb78f1b7d7852d115 makes it work again.
Guacamole with rdp breaks in the following commit 388815b181e297e1ad42d4c302e7808460b4305e v(freerdp3 and move to applications/fr/freerdp) .

### Steps to reproduce

1. Use Nixos Unstable
2. Install guacamole
3. Add a rdp connection
4. Try to connect via guacamole


### Expected behaviour

RDP to be working

### Screenshots

_No response_

### Relevant log output

```console
Apr 04 05:29:33 nc guacd[1776]: guacd[1776]: WARNING:        Support for protocol "rdp" is not installed
Apr 04 05:29:33 nc guacd[1776]: Support for protocol "rdp" is not installed
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.21, NixOS, 25.05 (Warbler), 25.05pre778048.2c8d3f48d339`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.13`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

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
GitHub: https://github.com/NixOS/nixpkgs/issues/395919
