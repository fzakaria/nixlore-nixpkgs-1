From: "Dulanjala007" <Dulanjala007@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: anydesk: Remote Display preview size is very small
Date: Wed, 23 Apr 2025 07:44:26 +0000
Message-ID: <401054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/401054
X-GitHub-Login: Dulanjala007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

preview display size is just a small box, but the mouse position is calculated via the full screen size, so it's very hard to calculate where to click to select items in remote device



### Steps to reproduce

just connect to a another device.

### Expected behaviour

remote display to be take the whole app space

### Screenshots

![Image](https://github.com/user-attachments/assets/cc23e2cd-5a79-418f-a189-4b513c9e471e)

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

system: "x86_64-linux"
host os: Linux 6.12.1, NixOS, 24.11 (Vicuna), 24.11.20241203.b681065
multi-user?: yes
sandbox: yes
version: nix-env (Nix) 2.24.10
channels(root): "nixos-22.05"
nixpkgs: /nix/store/w66xaybnxjf5zhxapxs3pd3zp7gxk9dw-source


### Notify maintainers



---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

_No response_

---
GitHub: https://github.com/NixOS/nixpkgs/issues/401054
