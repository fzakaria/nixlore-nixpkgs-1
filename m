From: "musjj" <musjj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: protonvpn-cli: An unknown error has occured. Please ensure that you have internet connectivity.
Date: Sun, 29 Oct 2023 06:46:55 +0000
Message-ID: <264110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/264110
X-GitHub-Login: musjj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
`protonvpn-cli` has completely stopped working. It used to work before, though.

### Steps To Reproduce
```
protonvpn-cli login <username>
protonvpn-cli connect
```
### Expected behavior
`protonvpn-cli` should be able to connect.

### Additional context
It looks like the repo has already been archived: https://github.com/ProtonVPN/linux-cli

Anyone know what's going on? Also, `protonvpn-gui` works alright.

### Notify maintainers

@wolfangaukang

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.59, NixOS, 23.11 (Tapir), 23.11.20231024.8efd5d1`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.17.1`
 - nixpkgs: `/nix/store/z1nvpjx9vd4151vx2krxzmx2p1a36pf9-source`

```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/264110
