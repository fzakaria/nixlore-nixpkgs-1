From: "Quoorex" <Quoorex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/xkeyboard_config: eu keyboard layout not available
Date: Tue, 27 May 2025 18:13:45 +0000
Message-ID: <411484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/411484
X-GitHub-Login: Quoorex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.05)

### Describe the bug

After upgrading my system to 25.05, I can no longer set the eu(nodeadkeys) layout.

### Steps to reproduce

NixOS configuration:
```
  services.xserver.xkb = {
    layout = "eu";
    variant = "nodeadkeys";
    options = "caps:escape";
  };
```

### Expected behaviour

Previously (on release 24.11) the layout would load just fine.

### Screenshots

_No response_

### Relevant log output

```console
The XKB keyboard definition failed to compile:
    [XKB-661] Couldn't process include statement for 'eu(nodeadkeys)'
    [XKB-769] Abandoning symbols file "(unnamed)"
    Failed to compile xkb_symbols
    [XKB-822] Failed to compile keymap
```

### Additional context

_No response_

### System metadata

(note: I'm still running 24.11, but the error occurs when building the 25.05 system)

- system: `"x86_64-linux"`
 - host os: `Linux 6.14.8, NixOS, 24.11 (Vicuna), 24.11.20250523.f09dede`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.14`
 - nixpkgs: `/nix/store/ilqr95vggnjqpbh6r0fiz2dw43iljg93-source`

### Notify maintainers



---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/411484
