From: "batonac" <batonac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: beeper: Icon does not display correctly in KDE taskbar/menu
Date: Wed, 21 May 2025 12:54:45 +0000
Message-ID: <409406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/409406
X-GitHub-Login: batonac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version
- Unstable

### Describe the bug
The Beeper package does not display its application icon correctly. Instead of the expected Beeper icon, only a generic "wayland" icon appears in the KDE taskbar, and there is no icon shown in the KDE application menu.

### Steps to reproduce
1. Install the Beeper package from Nixpkgs.
2. Launch Beeper from the KDE menu or via terminal.
3. Observe the icon in the KDE taskbar and the KDE application menu.

### Expected behaviour
The Beeper application should display its proper application icon in both the KDE taskbar and in the application menu.

### Screenshots

![Image](https://github.com/user-attachments/assets/9cd52e3d-4fd8-4f0f-b3f8-016c9830529f)

### Additional context
I haven't tested in other desktop environments.

Perhaps more icon sizes are needed?

![Image](https://github.com/user-attachments/assets/20c7be94-a041-4b52-a2b7-874b5d4d851e)

### Notify maintainers
@zh4ngx

### I assert that this issue is relevant for Nixpkgs
- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?
Add a :+1: [reaction] to [issues you find important].

---
GitHub: https://github.com/NixOS/nixpkgs/issues/409406
