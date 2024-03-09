From: "matj1" <matj1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Dark theme in GNOME is ignored by some GTK applications on NixOS.
Date: Sat, 09 Mar 2024 13:34:01 +0000
Message-ID: <294500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/294500
X-GitHub-Login: matj1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

I use GNOME desktop with the dark theme set in GNOME settings. Some GTK applications respect that, and some are light.

What has dark windows: Console, Nautilus (GNOME file browser), Dconf Editor, Settings, Evince (GNOME document viewer), REAPER, Ardour

What has light windows: Sushi (GNOME file previewer), LibreOffice, DrRacket, Oversteer, Virtual Machine Manager

I used Arch previously (until January) with the same version of GNOME, and this didn't happen there. I suspect that it is a deeper issue in a GTK library.

### Steps To Reproduce

1. Use GNOME.
2. Set dark theme in GNOME settings.
3. Launch the mentioned applications and see how light are the windows or at least window decorations.

### Expected behavior

I expect that the set dark theme would be respected by all GTK applications, at least those which respect it on Arch.

### Screenshots

Here are some screenshots of relevant applications:

![Settings – dark theme set](https://github.com/NixOS/nixpkgs/assets/22873928/731f1832-713c-414d-b400-bc54e8757e4c)
![DrRacket](https://github.com/NixOS/nixpkgs/assets/22873928/ea81b58f-70d6-4d08-828e-48b84a59fd98)
![Console](https://github.com/NixOS/nixpkgs/assets/22873928/1dd364c4-5755-49a5-85f6-d09143f8d3cf)
![LibreOffice](https://github.com/NixOS/nixpkgs/assets/22873928/9db6ebd8-8742-4eff-af20-03dc84ea2965)
![Sushi](https://github.com/NixOS/nixpkgs/assets/22873928/900348a3-72df-49df-8ffc-6282c5a5e173)

### Notify maintainers

@davidak
@bobby285271
@dasj19
@amaxine
@7c6f434c
@henrytill
@vrthra

### Metadata

- system: `"x86_64-linux"`
- host os: `Linux 6.6.18, NixOS, 24.05 (Uakari), 24.05pre592007.9df3e30ce24f`
- multi-user?: `yes`
- sandbox: `yes`
- version: `nix-env (Nix) 2.18.1`
- channels(root): `"nixos"`
- nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/294500
