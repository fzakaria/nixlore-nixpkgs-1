From: "telometto" <telometto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [Variety]: Application fails to auto start
Date: Sat, 26 Apr 2025 18:29:30 +0000
Message-ID: <402093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/402093
X-GitHub-Login: telometto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

As the title states. Variety fails to auto launch even though there is an entry for it (`variety.desktop`) inside of `~/.config`. The entry is created by ticking off 'Start Variety when the computer starts' inside the application's preferences.

None of the other startup files/applications inside that folder have issues launching automatically.

### Steps to reproduce

1. Open Variety.
2. Right click on the icon in the toolbar > 'Preferences' > select 'Start Variety when the computer starts'.
3. Log out/reboot.

### Expected behaviour

Nothing more than the application automatically starting at login.

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

```sh
# ~/.config/variety.desktop

[Desktop Entry]
Name=Variety
Comment=Variety Wallpaper Changer
Categories=GNOME;GTK;Utility;
Exec=/bin/bash -c "sleep 20 && /nix/store/a9ypw4xfkm30vxhcnsmxpb7wwb8xp30j-variety-0.8.13/bin/variety --profile /home/zeno/.config/variety/"
MimeType=text/uri-list;x-scheme-handler/variety;x-scheme-handler/vrty;
Icon=variety
Terminal=false
Type=Application
StartupNotify=false
Actions=Next;Previous;PauseResume;History;Preferences;
Keywords=Wallpaper;Changer;Change;Download;Downloader;Variety;
StartupWMClass=Variety
```

### System metadata

```
 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.24, NixOS, 25.05 (Warbler), 25.05.20250424.f771eb4`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.2`
 - nixpkgs: `/nix/store/707m8gfbdyxhg1sgkiw5x9zh84ya012r-source`
```

### Notify maintainers

@p3psi-boo
@AndersonTorres
@zfnmxt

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
GitHub: https://github.com/NixOS/nixpkgs/issues/402093
