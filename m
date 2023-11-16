From: "guzz46" <guzz46@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Application menu in LXQt 1.4 doesn't work
Date: Thu, 16 Nov 2023 20:22:50 +0000
Message-ID: <267954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/267954
X-GitHub-Login: guzz46
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
A clear and concise description of what the bug is.

### Steps To Reproduce
Steps to reproduce the behavior:
1. ...Upgrade to version 1.4 on unstable
2. ...Reboot
3. ...Click on the application menu icon and nothing happens

### Expected behavior
A clear and concise description of what you expected to happen.
The application menu should launch
### Screenshots
If applicable, add screenshots to help explain your problem.

### Additional context
Add any other context about the problem here.
When running lxqt-config from the terminal I get the error "Menu file not defined"
### Notify maintainers

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.1, NixOS, 23.11 (Tapir), 23.11pre547201.bf744fe90419`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - channels(root): `"nixos, unstable"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
output here
```
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.1, NixOS, 23.11 (Tapir), 23.11pre547201.bf744fe90419`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - channels(root): `"nixos, unstable"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/267954
