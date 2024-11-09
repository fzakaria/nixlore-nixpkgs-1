From: "ericswpark" <ericswpark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: kuro package missing desktop icon
Date: Sat, 09 Nov 2024 00:10:27 +0000
Message-ID: <354644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/354644
X-GitHub-Login: ericswpark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

The kuro package is missing the desktop icon, so the application shows up on the task bar as a blank item unless it is running.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Install Kuro
2. Observe empty icon in app search (KDE)
3. Pin app to taskbar. Icon stays blank until it is launched. When the app is closed the icon returns to the blank one.

### Expected behavior
The icon should be the one provided with the kuro project.

### Screenshots
![image](https://github.com/user-attachments/assets/084b0318-70ca-44a2-a6d3-7f32f38b2ac8)

On taskbar:
![image](https://github.com/user-attachments/assets/e3f33e94-c0a0-4e98-aa74-e39a7bebd0e3)

When opened:
![image](https://github.com/user-attachments/assets/fa7cfb96-a91e-4dfc-a66f-11987c94da41)

### Additional context

### Notify maintainers

@LostAttractor

### Metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.11.5, NixOS, 24.11 (Vicuna), 24.11.20241029.807e915`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.9`
 - nixpkgs: `/nix/store/m68ikm8045fj7ys7qvgr608z9l70hh1k-source`

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/354644
