From: "nrbray" <nrbray@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: bitwarden [Linux] app showing black screen after OS update : Removing the app data directory seemed to resolve
Date: Sat, 02 Dec 2023 18:18:13 +0000
Message-ID: <271722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/271722
X-GitHub-Login: nrbray
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

Since upgrading to 23.11 opening the bitwarden UI leaves a blank screen

running bitwarden from the command line, aka
/nix/store/rlyh52jycj52sxcacip8nw0nz81v10zz-bitwarden-2023.10.1/bin/bitwarden

generates the messages:    $ bitwarden
    (node:6415) DeprecationWarning: file property is deprecated and will be removed in v5.
    (Use `electron --trace-deprecation ...` to show where the warning was created)

      $ bitwarden
      (node:6415) DeprecationWarning: file property is deprecated and will be removed in v5.
      (Use `electron --trace-deprecation ...` to show where the warning was created)

### Steps To Reproduce
Steps to reproduce the behavior:

Either launch from pinned icon in Gnome or exec from command line

### Expected behavior

UI with login screen

### Screenshots

![Screenshot from 2023-12-02 18-11-58](https://github.com/NixOS/nixpkgs/assets/1032934/5370ab71-bf6f-4fec-83ce-39725fd793d8)

### Additional context
Add any other context about the problem here.

### Notify maintainers

@r-ryantm @amarshall

### Metadata

      $ nix-shell -p nix-info --run "nix-info -m"
       - system: `"x86_64-linux"`
       - host os: `Linux 6.1.64, NixOS, 23.11 (Tapir), 23.11.20231201.5de0b32`
       - multi-user?: `yes`
       - sandbox: `yes`
       - version: `nix-env (Nix) 2.18.1`
       - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/271722
