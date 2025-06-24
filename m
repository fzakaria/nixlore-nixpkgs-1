From: "ahydronous" <ahydronous@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Vesktop: "Discord Titlebar" still doesn't fix window controls glitch despite fix in same Flatpak version
Date: Tue, 24 Jun 2025 21:32:46 +0000
Message-ID: <419697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/419697
X-GitHub-Login: ahydronous
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.05)

### Describe the bug

In Vencord, there is a setting:

![Image](https://github.com/user-attachments/assets/c9c2a057-01d9-47e5-9502-8e883fd58efe)

this sets the titlebar to Discord's custom Electron titlebar instead of GTK. However, the window controls are rendered over by other controls which also spawn to the right:

![Image](https://github.com/user-attachments/assets/18a0963d-9626-4ca7-b449-a524b44641c5)

The Flatpak package does not suffer this issue anymore but it did in the past (forgot to take a screenshot). Sadly I can't find the commit in Vesktop's commit history.

Both `nixpkgs` and Flatpak version are at 1.5.7

### Steps to reproduce

1. Open Vesktop
2. Settings
3. Vesktop Settings
4. Enable `Discord Titlebar`

### Expected behaviour

Window controls should render

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

-

### Notify maintainers

@getchoo @Scrumplex @vgskye @pluiedev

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
GitHub: https://github.com/NixOS/nixpkgs/issues/419697
