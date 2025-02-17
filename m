From: "Impqxr" <Impqxr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: telegram-desktop: UI glitches after certain actions
Date: Mon, 17 Feb 2025 22:03:27 +0000
Message-ID: <382955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/382955
X-GitHub-Login: Impqxr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

After right clicking on the message input field and hovering over the context menu, the user interface behaves strangely, "doubles" and almost unusable

### Steps to reproduce

(the effect is more noticeable on full screen)
1. Right click on message input field
2. Hover over the context menu

### Expected behaviour

UI should be responsive and not "double" like on the video(see Screenshots)

### Screenshots

https://github.com/user-attachments/assets/a515d767-71c1-445d-8ad7-17f502920125

### Relevant log output

```console
qt.gui.imageio.jpeg: Corrupt JPEG data: premature end of data segment
qt.text.font.db: OpenType support missing for "Open Sans", script 15
qt.text.font.db: OpenType support missing for "vazirmatn ui nl", script 15
qt.qpa.wayland: Creating a popup with a parent, QWidgetWindow(0x75c583be6500, name="TWidgetClassWindow") which does not match the current topmost grabbing popup, QWidgetWindow(0x75c55569c2c0, name="TWidgetClassWindow") With some shell surface protocols, this is not allowed. The wayland QPA plugin is currently handling it by setting the parent to the topmost grabbing popup. Note, however, that this may cause positioning errors and popups closing unxpectedly. Please fix the transient parent of the popup.
```

### Additional context

I couldn't reproduce the bug on Arch Linux and it only happens on NixOS [ref](https://github.com/telegramdesktop/tdesktop/issues/28873#issuecomment-2627616388)

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.13.1-zen1, NixOS, 25.05 (Warbler), 25.05.20250215.8bb3716`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.12`
 - nixpkgs: `/nix/store/mxnwc7l3qhmb462idjbzvn9jr9yip0pl-source`

### Notify maintainers

@NickCao 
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
GitHub: https://github.com/NixOS/nixpkgs/issues/382955
