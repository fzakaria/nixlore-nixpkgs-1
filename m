From: "Antiarchitect" <Antiarchitect@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: lens Lens Error EACCES permission denied
Date: Mon, 16 Oct 2023 09:03:35 +0000
Message-ID: <261358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/261358
X-GitHub-Login: Antiarchitect
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Running `lens` from packages shows:

`Could not load extensions: EACCES: permission denied. unlink '/home/andrey/.config/Lens/extensions/cli-lens-extension/cli-lens-extension-0.13.0.tgz'`

### Steps To Reproduce
Steps to reproduce the behavior:
1. Install lens as non-root user via configuration.nix and `nixos-rebuild switch --upgrade`
2. Run lens as non-root user
3. Get an error window

### Expected behavior
Lens runs without an error above

### Screenshots
![image](https://github.com/NixOS/nixpkgs/assets/50209/4a87270c-a44e-456d-a2a1-dc2a7f427f13)

### Additional context


### Notify maintainers
@dbirks 
@RossComputerGuy 

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.5.6, NixOS, 23.05 (Stoat), 23.05.4172.bd1cde45c778`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.5`
 - channels(root): `"nixos-23.05, nixos-hardware, nixos-unstable"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/261358
