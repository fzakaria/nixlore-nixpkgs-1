From: "Thatoo" <Thatoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nextcloud-client: freezes
Date: Tue, 21 Jan 2025 11:15:18 +0000
Message-ID: <375503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/375503
X-GitHub-Login: Thatoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (24.11)

### Describe the bug

After sometime using nextcloud-client, it freezes and I have to close the process (kill) and reopen it.

### Steps to reproduce

- open nextcloud-client
- open the settings panel
- move between the different nexctcloud accounts and force sync (for example)
- after a minute or so of usingit, nextcloud freezes.

### Expected behaviour

Should not freeze

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

I'm using Cosmic.

If I launch nextcloud from terminal, I get theses logs : 

```
QGuiApplication::setDesktopFileName: the specified desktop file name ends with .desktop. For compatibility reasons, the .desktop suffix will be removed. Please specify a desktop file name without .desktop suffix
nextcloud.gui.application: Migrating old config from "/home/thatoo/.local/share/Nextcloud" to "/home/thatoo/.config/Nextcloud"
nextcloud.gui.application: Failed to move the old config directory to its new location ( "/home/thatoo/.local/share/Nextcloud" to "/home/thatoo/.config/Nextcloud" )
nextcloud.gui.application: Will move the individual files QList("Nextcloud_Accolades_sync.log", "nextcloud_defis_sync.log", "nextcloud_les_toits_partages_sync.log", "nextcloud_sync.log")
nextcloud.gui.application: Fallback move of  "Nextcloud_Accolades_sync.log" also failed
nextcloud.gui.application: Fallback move of  "nextcloud_defis_sync.log" also failed
nextcloud.gui.application: Fallback move of  "nextcloud_les_toits_partages_sync.log" also failed
nextcloud.gui.application: Fallback move of  "nextcloud_sync.log" also failed
```

If I manually move config from "/home/thatoo/.local/share/Nextcloud" to "/home/thatoo/.config/Nextcloud" before opening, then I don't get this logs but after rebooting the computer, then it comes back.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.71, NixOS, 24.11 (Vicuna), 24.11.20250114.9c6b49a`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.11`
 - channels(root): `"nixos-24.05"`
 - nixpkgs: `/nix/store/2csx2kkb2hxyxhhmg2xs9jfyypikwwk6-source`


### Notify maintainers

@Kranzes 
@SuperSandro2000 
---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/375503
