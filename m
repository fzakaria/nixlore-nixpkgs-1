From: "Anifyuli" <Anifyuli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Always failed connecting to zero config Mikrotik routerBoard with Winbox & delay on scanning process
Date: Tue, 30 Jul 2024 22:56:05 +0000
Message-ID: <331175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/331175
X-GitHub-Login: Anifyuli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Hello, I want to reporting bugs/problems on my Winbox on NixOS. The problems is delay process of scanning neighbor router & always failed to connect it. I try Winbox on Windows 10 in VirtualBox VM and it can success to connect & show Winbox dashboard. I confuse with it.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Install Winbox using `programs.winbox.*`
2. Connect my LAN to USB adapter
3. Allow wired connection in Settings
4. Open Winbox
5. Get delayed neighbor scanning
6. Router appear and add stock username & password
7. Failed to connect

### Expected behavior
It can connect and open Winbox dashboard

### Screenshots
System always report "connecting" & can't connect
![Screenshot from 2024-07-27 14-19-19](https://github.com/user-attachments/assets/b8ea4377-5350-407d-b3a4-d5a8fd0edccc)
Opening Winbox and get delayed neighbor scanning
![Screenshot from 2024-07-27 14-25-59](https://github.com/user-attachments/assets/92ea7a33-ed03-4578-8587-8ecbc93b29f2)
Mikrotik router appear
![Screenshot from 2024-07-27 14-28-25](https://github.com/user-attachments/assets/07650fa4-bdf7-44a7-b6c4-c514f629fc3f)
And last I get failed to connect to router
![Screenshot from 2024-07-27 14-29-13](https://github.com/user-attachments/assets/8059ab58-e8bd-4475-aeb1-58e9e99d0505)

### Additional context
I always get "connecting" status on GNOME Settings -> Network. I haven't idea to fix it. I try to override Wine version to winWoWPackages.wineStaggingFull or use default dependencies I still failed to connect it. But I try on Windows 10 on VM it can connect successfully.

### Notify maintainers
@yrd

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[anifyuli@ThinkPad-X280:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.42, NixOS, 24.11 (Vicuna), 24.11.20240727.b73c222`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.5`
 - channels(root): `"home-manager, nixos, nixos-hardware"`
 - nixpkgs: `/nix/store/qxf6anli54ij0q1sdlnlgx9hyl658a4v-source`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/331175
