From: "Thatoo" <Thatoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: element-desktop : Neither notification on screen, nor in Gnome notification center
Date: Thu, 04 Apr 2024 09:36:37 +0000
Message-ID: <301493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/301493
X-GitHub-Login: Thatoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

Notification from Element desktop don't display. I got the sound notification and Element icon shows me there is a notification but it doesn't display as if I was in "don't disturb" mode except I'm not and it doesn't appear in notification centre neither (which it should even though I would be in "don't disturb" mode).

### Steps To Reproduce
Steps to reproduce the behavior:
1. Install element-desktop on nixos 23.11 with Gnome under wayland or X11 (issue happen on both)
2. receive a message while having element-desktop reduced
3. hear the sound of notification
4. see a little red number on the right side of Element icon in the dash bar
5. Notification doesn't display on the screen and doesn't appear in notification center

### Expected behavior
Notification should appear on screen and in notification center as it does for Firefox and Thunderbird

### Notify maintainers

@Ma27  @fadenb @mguentner @Ralith @dali99 @sumnerevans @NickCao 

### Metadata
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.82, NixOS, 23.11 (Tapir), 23.11.5742.219951b495fc`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - channels(root): `"nixos-23.11, nixos-unstable"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/301493
