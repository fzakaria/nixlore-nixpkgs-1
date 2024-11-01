From: "nukdokplex" <nukdokplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Spotify app deauthorizes me every reboot
Date: Fri, 01 Nov 2024 15:05:44 +0000
Message-ID: <352888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/352888
X-GitHub-Login: nukdokplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
About 3-4 weeks i am facing issue with Spotify application (pkgs.spotify). App just asks me to sign in every time i boot and that is very annoying. BUT if i close spotify and open it again without any reboots it will not ask to sign in and just bring me to my music.
### Steps To Reproduce
Steps to reproduce the behavior:
1. Install NixOS with home-manager as module and add to home.packages (or even to system environment.packages it doesn't matter) spotify package
2. Open spotify and sign in using browser
5. Close spotify gracefully and reboot
6. Login to your account, open spotify and it asks to sign in again... **bruh**

### Expected behavior
Spotify not asks me to sign in every reboot

### Screenshots
![image](https://github.com/user-attachments/assets/3f0f38b5-52d5-4f39-9c48-6f3ddaea73c6)

### Additional context
I have already tried:
1. Removed spicetify (i use this one: [github:Gerg-L/spicetify-nix](https://github.com/Gerg-L/spicetify-nix))
2. Many times i removed those directories: ~/.cache/spotify and ~/.config/spotify. Signed in again then
3. Successfully overrided attributes of pkgs.spotify to bump version. (Tried latest stable and edge at the moment), nothing changed

### Notify maintainers
@ftrvxmtrx @sheenobu @timokau @Ma27

### Metadata
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.58, NixOS, 24.11 (Vicuna), 24.11.20241025.18536bf`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.9`
 - nixpkgs: `/nix/store/wb6agba4kfsxpbnb5hzlq58vkjzvbsk6-source`

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/352888
