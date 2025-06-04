From: "z3k0sec" <z3k0sec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: burpsuite-pro: UI Glitch in Burp Suite Pro 2025.4.4 on NixOS - Unreadable Request Text Until Hover or Select
Date: Wed, 04 Jun 2025 02:15:15 +0000
Message-ID: <413767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/413767
X-GitHub-Login: z3k0sec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.05)

### Describe the bug

**Burp Suite Version:** burpsuite_pro_v2025.4.4.jar

**Operating System:**
NixOS (rolling release) running in VMWare Workstation
Window Manager: i3

**Java version:**
```
openjdk version "21.0.7" 2025-04-15  
OpenJDK Runtime Environment (build 21.0.7+6-nixos)  
OpenJDK 64-Bit Server VM (build 21.0.7+6-nixos, mixed mode, sharing)
```

**Bug Description:**
When launching Burp Suite, the UI appears glitched and the text in various areas (notably the Repeater > Request panel) is unreadable. The text becomes visible only when hovered over with the mouse or selected using keyboard shortcuts like Ctrl + A.

### Steps to reproduce

**Steps to Reproduce:**

1. Launch burpsuite_pro_v2025.4.4.jar on NixOS with i3 window manager
2. Navigate to the Repeater tab
3. Send a request via browser and intercept it
4. Observe that the request content is not visible unless selected or hovered over

**Reproducibility:**
Consistently reproducible on NixOS (i3 WM).
Does not occur on Arch Linux with the same Java version.

### Expected behaviour

UI elements and request content should be immediately visible and readable without requiring selection or mouse hover.

### Screenshots

![Image](https://github.com/user-attachments/assets/f2b2b3df-6579-4d84-907e-f310c1a51523)

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.31, NixOS, 25.05 (Warbler), 25.05.803297.10d7f8d34e5e`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.3`
 - channels(root): `"home-manager-25.05.tar.gz, nixos-25.05"`
 - nixpkgs: `/nix/store/8fbwrdjnkysqayqwc19y2gcw082jd5rq-nixos-25.05/nixos`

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
GitHub: https://github.com/NixOS/nixpkgs/issues/413767
