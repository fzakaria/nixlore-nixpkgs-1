From: "systematichaos" <systematichaos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: NixOS installer cannot detect connection to internet
Date: Sun, 01 Dec 2024 03:28:55 +0000
Message-ID: <360653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/360653
X-GitHub-Login: systematichaos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Describe the bug

Nixos installer does not detect internet, NAT setup in VMware Workstation 17 Pro

## Steps To Reproduce

Steps to reproduce the behavior:

1. Boot NixOS 24.11 in Vmware workstation 17 (17.0.0 build-20800274)
2.  Auto installer keeps throwing error:

    "This computer does not satisfy the minimum requirements for installing NixOS. Installation cannot continue.

    The system is not connected to the Internet."

## Expected behavior

Expected behavior should be that installer would detected that I am on Internet and start the installation process.

## Screenshots

![image](https://github.com/user-attachments/assets/aca180ed-d08d-4b5e-8cc4-ac72083b1c70)

![image](https://github.com/user-attachments/assets/7dc63250-58a5-4abe-add4-bb0b7803574c)

## Additional context

## Metadata

![image](https://github.com/user-attachments/assets/dafe5389-2ce7-4e21-9d62-e3d9f8573560)

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/360653
