From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: vesktop: large regular single-core CPU spikes
Date: Thu, 21 Nov 2024 21:57:15 +0000
Message-ID: <358005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/358005
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Describe the bug

Vesktop regularly spikes single-core CPU usage, even while running in the background. This is likely to be an upstream bug (or even a discord bug), but I'm opening it here to track it.

## Steps To Reproduce

Steps to reproduce the behavior:

1. Observe per-core CPU usage
2. Open vesktop
3. Wait for it to load
4. (Optional) close vesktop (but leave it open in tray)
5. Observe per-core CPU usage

## Expected behavior

No noticeable CPU spiking behavior.

## Screenshots

w/o vesktop:

![image](https://github.com/user-attachments/assets/e7c56ad3-9a0d-4447-a1a4-2cb73da3f22d)

w/ vesktop:

![image](https://github.com/user-attachments/assets/d14a02a5-71fe-46f8-9fda-70f5e1817d72)

## Additional context

None

## Metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.11.7, NixOS, 24.11 (Vicuna), 24.11.19700101.dirty`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.10`
 - nixpkgs: `/nix/store/1b3nl1m5dgb1866c6nvwvwk2i5kjs27z-source`

## Notify maintainers

@getchoo, @Scrumplex, @vgskye, @pluiedev

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/358005
