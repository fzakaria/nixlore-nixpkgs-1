From: "awebeer256" <awebeer256@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: LibreWolf is missing some settings
Date: Fri, 29 Mar 2024 22:46:52 +0000
Message-ID: <300107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/300107
X-GitHub-Login: awebeer256
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
The Nix version of LibreWolf is missing the "LibreWolf" page of its settings.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Install the `librewolf` Nix package.
2. Run the resulting `librewolf` program.
3. Navigate to `about:preferences`.

### Expected behavior
On the top-left, you should see a list of categories:
- General
- Home
- Search
- Privacy & Security
- LibreWolf

And if you've enabled Firefox Sync on the LibreWolf page, you'll also see:
- Sync

### Actual behaviour
The "LibreWolf" category does not appear.

### Screenshots
Expected (taken from the Flatpak package):
![screenshot-lw-prefs](https://github.com/NixOS/nixpkgs/assets/26385859/aaf0b187-9fa6-4229-bef5-057f9b64a486)

Actual:
![screenshot-lw-prefs-missing](https://github.com/NixOS/nixpkgs/assets/26385859/8ebdcb6c-1c87-40cc-8916-74f52494ce4e)

### Additional context
I noticed this bug appear somewhere in the past…6 months I think, but I didn't bother reporting it until now because I've already changed all of the settings in the missing category that I want to, so I wasn't personally impacted.

### Notify maintainers
@squalus

### Metadata
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.7.10, NixOS, 23.11 (Tapir), 23.11.5648.44733514b72e`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - channels(root): `"nixos-23.11, nixos-small-23.11-small, nixos-unstable, nixos-unstablesmall"`
 - channels(<myusername>): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/300107
