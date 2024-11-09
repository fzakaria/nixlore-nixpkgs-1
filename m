From: "SandWoodJones" <SandWoodJones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Nifskope is broken on Wayland and unresponsive on X11
Date: Sat, 09 Nov 2024 09:05:24 +0000
Message-ID: <354718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/354718
X-GitHub-Login: SandWoodJones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Launching Nifskope on Wayland causes heavy flickering, mouse cursor trailing and unusability.
Launching it in X11 gives better results but the render view is unresponsive. If I drag the mouse to move the camera or toggle options such as wireframing then manually trigger an update by, for example, minimizing and maximizing the screen, I'll see the reflected changes

### Steps To Reproduce
Steps to reproduce the behavior:
1. Install `nifskope` by adding it to `environment.systemPackages`.
2. Launch it on Wayland and notice problems.
3. Switch to X11, load some .NIF file, notice how the render view wasn't updated, manually update the window, notice how the model is now loaded.

### Expected behavior
Ideally the program would work on Wayland but as long as it's usable in X11 I'd consider this fixed.

### Screenshots
![Exemple of a frozen screen on Wayland](https://github.com/user-attachments/assets/87065cb3-a934-4abe-a4a9-cea6c9bc7ff9)

### Additional context
I'm using NixOS's plasma6 desktop environment for both Wayland and X11 tests.
I've tested on an unstable system and using a 24.05 overlay for this package and both versions presented these problems. Additionally, the stable version did not launch at all on Wayland and crashed initially on X11.

### Notify maintainers
It seems like this package is maintainer-less as both individuals who were previously responsible for it were removed and there have been no other changes apart from treewide

### Metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.11.5-zen1, NixOS, 24.11 (Vicuna), 24.11.20241105.4aa3656`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.10`
 - nixpkgs: `/nix/store/sh0v21n9zc03b94qjj4jkkg5mbsjkpzr-source`

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/354718
