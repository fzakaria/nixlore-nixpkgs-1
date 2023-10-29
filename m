From: "dougkeiller" <dougkeiller@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Error in
Date: Sun, 29 Oct 2023 02:52:44 +0000
Message-ID: <264085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/264085
X-GitHub-Login: dougkeiller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
A clear and concise description of what the bug is.

Attempt nixos-rebuild switch and get an error

### Steps To Reproduce
Steps to reproduce the behavior:
1. nixos-rebuild switch --verbose
2. ...
3. ...

### Expected behavior
A clear and concise description of what you expected to happen.

Expect a nixos-rebuild switch

Log goes through entire process, but at end get an error:

$ nix-env -p /nix/var/nix/profiles/system --set /nix/store/fsj47fa8cnx8wvqaxyks2w69vbk40vyx-nixos-system-nixos-23.11pre541036.63678e9f3d3a
error: creating symlink from '/nix/var/nix/profiles/.0_system' to 'system-83-link': Permission denied

### Screenshots
If applicable, add screenshots to help explain your problem.

![image](https://github.com/NixOS/nixpkgs/assets/128188043/c446e371-b676-4eb3-9ae0-5182416e077a)

### Additional context
Add any other context about the problem here.

### Notify maintainers

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.58, NixOS, 23.11 (Tapir), 23.11pre537656.7c9cc5a6e5d3`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.17.1`
 - channels(root): `"23.05-23.05, nixos, nixpkgs"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
output here
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/264085
