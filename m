From: "gerpiet" <gerpiet@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: The UI of Spotify doesn't work (it shows a black screen)
Date: Thu, 01 Feb 2024 20:40:34 +0000
Message-ID: <285629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/285629
X-GitHub-Login: gerpiet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
When opening spotify, the app works but the UI is black.
"The app works" means:
 - Pressing space continues the song and shows the song in the title bar
 - Playing the song in the web client shows the song in the title bar of the desktop client
 - The mouse pointer changes when moving across the black screen
 - Etc...

### Steps To Reproduce
Open Spotify

### Expected behavior
A working UI, not a black screen.

### Screenshots
The result:
![image](https://github.com/NixOS/nixpkgs/assets/123326988/eebe3fda-26b0-4f81-9844-1463ac831327)


### Additional context
- Spotify has not updated since the last time I updated. When running Spotify from the terminal in the generation that last worked it shows the same errors as it does now.
- When logging into Gnome from the latest generation Gnome frooze right after logging in once. This did happen only once until now though.

### Notify maintainers
I'm not sure whether to notify the Spotify maintainers because it is not Spotify itself that caused the issue.

### Metadata
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.75, NixOS, 24.05 (Uakari), 24.05.20240129.97b17f3`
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
GitHub: https://github.com/NixOS/nixpkgs/issues/285629
