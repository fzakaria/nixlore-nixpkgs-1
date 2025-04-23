From: "malikwirin" <malikwirin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: wofi: emojis not visible
Date: Wed, 23 Apr 2025 07:58:50 +0000
Message-ID: <401056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/401056
X-GitHub-Login: malikwirin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

When starting wofi-emoji I do not get a preview of the emoji before choosing one. After choosing the emoji is visible.

### Steps to reproduce

Using wofi-emoji from 24.11 or the master branch or executing the command `echo -e "😀\n😁\n😂\n🤣" | wofi --dmenu`

### Expected behaviour

Like shown in [wofi-emoji's Readme](https://github.com/Zeioth/wofi-emoji/blob/master/README.md):  ![Screenshot of wofi-emoji in action](https://i.imgur.com/8XiUoh6.png)

### Screenshots

![Image](https://github.com/user-attachments/assets/d424044c-80e3-434c-bcc0-95a7259d8de1)

### Additional context

Using Hyprland
Adding `noto-fonts-emoji` to `home.packages` did not fix it

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.87, NixOS, 24.11 (Vicuna), 24.11.20250423.11fbaa8`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.14`
 - nixpkgs: `/nix/store/wlsy6nylx2sy14gah0x2fvh433nqzfkg-source`

### Notify maintainers

@JohnRTitor @ymarkus @Aleksanaa @christoph-heiss 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/401056
