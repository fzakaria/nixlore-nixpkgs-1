From: "Anifyuli" <Anifyuli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: VirtualBox not respond any mouse clik on entire menu & it window
Date: Tue, 07 May 2024 01:50:19 +0000
Message-ID: <309699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/309699
X-GitHub-Login: Anifyuli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Hi Mister, I found bugs in VirtualBox stable (23.11 now) and unstable channel with same bugs. It is if I click bottom menu in fullscreen view, it makes all of mouse/click input not respond by VirtualBox. I must kill it from proccess to close it or using keybind Host + H to force halt running VM. This bug affect on any apps if VM still running. I was disable VirtualBox keyboard capture option, but it not change anything

### Steps To Reproduce
Steps to reproduce the behavior:
1. Open a VM in VirtualBox
2. Change VM window to fullscreen
3. Click bottom menu (it position by default in bottom)
4. Clicked menu (such as Help, View, etc) not showing it contents
5. VirtualBox can't respond any click input to it in any menus

### Expected behavior
This silly problems not appear and it can run flawlessly

### Screenshots
- I open VM in fullscreen view
![image](https://github.com/NixOS/nixpkgs/assets/73734843/b8c38cbf-1a73-4961-98ac-989ff376fa7a)
- I click "Machine" menu on bottom and it can't show it contents
![image](https://github.com/NixOS/nixpkgs/assets/73734843/bf1b56c3-06ec-4ce8-9f55-b269d8e2e458)
- After that, I back to normal window with fullscreen keymap (Host + F, Right Ctrl in my system) and I can't click anything in VM window
![image](https://github.com/NixOS/nixpkgs/assets/73734843/c4509174-3c42-4916-af79-76042a40e170)
- I can't click exit window button, I must kill VM with Host + H
![image](https://github.com/NixOS/nixpkgs/assets/73734843/83fbca0a-c32a-4ac0-904d-cb3d39d2c202)

### Additional context
I wish it can solved soon as possible. You can check my applied configs [here](https://github.com/Anifyuli/my-nixos/blob/main/programs/virtualbox.nix)

### Notify maintainers
@NixOS/VirtualBox @svanderburg

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
anifyuli@ThinkPad-X280:~  
$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.90, NixOS, 23.11 (Tapir), 23.11.6827.383ffe076d9b`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - channels(root): `"android-nixpkgs, home-manager-23.11.tar.gz, nixos-23.11, nixos-hardware, nixos-unstable"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/309699
