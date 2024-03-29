From: "Thatoo" <Thatoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Hebrew spell checker on gnome apps only
Date: Fri, 29 Mar 2024 07:51:18 +0000
Message-ID: <299924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/299924
X-GitHub-Login: Thatoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

Hello, I'm new to nixos and so far so good but I encounter an issue right now, spell check on all gnome apps are not working properly.
The only available language is Hebrew (I don't know why hebrew as I set everything to french).
Spell check work perfectly in Libreoffice and Thunderbird though.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Install NixOS Gnome ISO
2. Copy/paste /home from previous debian installation
3. Install some apps
4. Test apps such as Text Editor or apostrophe
5. Check available languages for spell check
6. Only Hebrew is available

### Expected behavior
I would have expected to have only the french option as I set all locales to fr or maybe french and english (maybe there by default).

### Screenshots
![image](https://github.com/NixOS/nixpkgs/assets/464782/8b5bab25-16a0-4e55-8fed-3a6e21fe7fc3)

### Additional context
Couuld it be linked to https://github.com/NixOS/nixpkgs/issues/152981 ?

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.82, NixOS, 23.11 (Tapir), 23.11.5648.44733514b72e`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - channels(root): `"nixos-23.11"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/299924
