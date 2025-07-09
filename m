From: "brianmay" <brianmay@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: waybar: crashes while running remmina
Date: Wed, 09 Jul 2025 00:45:35 +0000
Message-ID: <423670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/423670
X-GitHub-Login: brianmay
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.05)

### Describe the bug

If I start remmina (just start no need to do anything) it kills my waybar, and the waybar cannot be restarted until after I exit remmina. If restarting waybar manually I get the error in the log below.

### Steps to reproduce

Run remmina with a sway session that has waybar.

### Expected behaviour

waybar should not crash

### Screenshots

_No response_

### Relevant log output

```console
** (waybar:39398): WARNING **: 10:42:08.695: Status Notifier Item with bus name ':1.119' and object path '/org/ayatana/NotificationItem/remmina_icon' is already registered

(waybar:39398): Gtk-CRITICAL **: 10:42:08.696: gtk_icon_info_load_symbolic_for_context: assertion 'icon_info != NULL' failed
zsh: segmentation fault (core dumped)  waybar
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.35, NixOS, 25.05 (Warbler), 25.05.20250629.b43c397`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.3`
 - nixpkgs: `/nix/store/j95fcik6rzsydwips4m89dmlvfj9hg9y-source`

### Notify maintainers

waybar: @FlorianFranzen @lovesegfault @minijackson @rodrgz @Synthetica9 @khaneliman
remmina: @bbigras @melsigl @ryantm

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
GitHub: https://github.com/NixOS/nixpkgs/issues/423670
