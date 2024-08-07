From: "wizardlink" <wizardlink@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Some Steam games using Steamworks fail to connect
Date: Wed, 07 Aug 2024 12:44:37 +0000
Message-ID: <332990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/332990
X-GitHub-Login: wizardlink
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

As the title entails, certain games, namely Ground Branch, Dungeon Defenders and Grocery Store Simulator fail to gather information from Steam, such as my friend list or trigger the overlay's invite window.

I cannot for the life of me understand why, I have attempted to wipe Steam's local contents to no avail and ended up re-installing my system which has fixed my issue. Here's the caveat of all this: My laptop which has basically the same configuration (minus the services and open ports) does not presents the same issues, this issue only has occurred after weeks of use so I am now unsure whether it is a problem with NixOS or Steam - however as I mentioned, cleaning files from Steam does not fixes the issue so I'm inclined to think it's an issue in the NixOS side.

### Steps To Reproduce
I do not know how to reproduce this behaviour, but [my configuration is public](https://github.com/wizardlink/linuxware) if that helps.

### Expected behavior
I should be able under these games to connect to Steam's API and invite friends, inside them my hostname usually gets assigned as my username.

### Screenshots
![image](https://github.com/user-attachments/assets/af360950-836b-456a-86b9-c40556192ca8)
> (Ground Branch) I should be able to see servers here, friends are able to see a few. Same case in Dungeon Defenders.

![image](https://github.com/user-attachments/assets/84e0fd74-7615-49b7-b6f4-12e79876ff21)
> (Grocery Store Simulator) My name should not be my hostname and the icon not white - the invite friends should also open the steam overlay.

### Additional context
- [Ground Branch logs](https://drive.proton.me/urls/MM7E17NP08#9vznpH6ClT5s)
- [Grocery Story Simulator logs](https://github.com/user-attachments/files/16524631/steam-2961880.log)

### Notify maintainers
@atemu @eclairevoyant @k900 @mkg20001

### Metadata
```console
 - system: `"x86_64-linux"`
 - host os: `Linux 6.10.1-zen1, NixOS, 24.11 (Vicuna), 24.11.20240802.d049530`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.5`
 - channels(root): `"nixos-24.05"`
 - nixpkgs: `/nix/store/920a6ivyd50598z8djw9x3mr33gys0j5-source`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/332990
