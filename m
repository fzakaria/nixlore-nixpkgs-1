From: "aria-dos" <aria-dos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Trouble running Squeekboard under SwayWM
Date: Sun, 03 Nov 2024 15:30:31 +0000
Message-ID: <353415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/353415
X-GitHub-Login: aria-dos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Squeekboard fails to appear when invoked.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Install `pkgs.squeekboard`. (Add `pkgs.squeekboard` to `environment.systemPackages` in `configuration.nix`. Have `nixos-rebuild switch` pass.)
2. Run `squeekboard` in the terminal.
3. Have it print the output below, then hang.
```sh
** (squeekboard:53082): WARNING **: 15:52:43.339: No system layout present

** (squeekboard:53082): WARNING **: 15:52:43.340: Could not register to session manager: Cannot invoke method; proxy is for the well-known name org.gnome.SessionManager without an owner, and proxy was constructed with the G_DBUS_PROXY_FLAGS_DO_NOT_AUTO_START flag
```
### Expected behavior
A clear and concise description of what you expected to happen.
1. Install `pkgs.squeekboard`.
2. Run `squeekboard` in the terminal.
3. The squeekboard virtual keyboard displays on the screen. 

### Additional context
Running NixOS + SwayWM with greetd as greeter.
[Also posted here in the squeekboard repo.](https://gitlab.gnome.org/World/Phosh/squeekboard/-/issues/426)

### Notify maintainers
@artturin
@tomfitzhenry

### Metadata
- system: `"x86_64-linux"`
- host os: `Linux 6.6.58, NixOS, 24.05 (Uakari), 24.05.6043.64b80bfb316b`
- multi-user?: `yes`
- sandbox: `yes`
- version: `nix-env (Lix, like Nix) 2.91.1`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/353415
