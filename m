From: "InSelfControll" <InSelfControll@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: NixOS 24.11 Plasma6 ISO is broken
Date: Tue, 10 Dec 2024 03:00:44 +0000
Message-ID: <363797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/363797
X-GitHub-Login: InSelfControll
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Describe the bug

ISO not loading on VM and barely loading on bare metal machine.
The installation failed 7 times yesterday and at 8th time it succeed but half of the system is broken and things like mounts barely work too, crashing the system to emergency mode.

## Steps To Reproduce

Steps to reproduce the behavior:

1. Download the latest ISO
2. trying to install it - it'll stuck on black screen for 5 minutes
3. Installation will crash

## Expected behavior

Clean install stable OS like the old one was version 23.11/23.05

## Screenshots
Example on VM.
![image](https://github.com/user-attachments/assets/adbe9f25-3f9e-4808-a109-1ef5899c7c53)
stuck like this for more than 5 minutes.
## Additional context
OS unstable currently I somehow succeed to install it on my main system but I'll have to format again since nothing works.
The name of the ISO says plasma6 while the installation itself installs plasma5.

## Metadata

## Notify maintainers

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/363797
