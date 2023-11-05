From: "mrtnvgr" <mrtnvgr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Wine can't load OpenGL if its called from /nix/store
Date: Sun, 05 Nov 2023 02:53:11 +0000
Message-ID: <265560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/265560
X-GitHub-Login: mrtnvgr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

Wine fails to load OpenGL when ran from /nix/store path

### Steps To Reproduce

Fails
`/nix/store/bha9n5s9jgsf624j8c5wb9cgmplb715j-wine-wow-8.5-staging/bin/wine ./Celeste.exe`: [logs](https://pastebin.com/raw/XJLj9ewS)

### Expected behavior

Runs successfully
`wine ./Celeste.exe`: [logs](https://pastebin.com/raw/WZchk5rf)

### Screenshots
If applicable, add screenshots to help explain your problem.

### Additional context
Add any other context about the problem here.

### Notify maintainers

@avnik @7c6f434c @bendlas @jmc-figueira @reckenrode

### Metadata
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.60, NixOS, 23.11 (Tapir), 23.11.20231102.fa804ed`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.17.1`
 - channels(root): `"nixos-23.05"`
 - channels(user): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/265560
