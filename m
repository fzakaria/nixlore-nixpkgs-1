From: "plebhash" <plebhash@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `bitcoind` doesn't have wallet methods enabled
Date: Tue, 12 Mar 2024 22:31:09 +0000
Message-ID: <295444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/295444
X-GitHub-Login: plebhash
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
`bitcoind` doesn't have wallet methods enabled.

### Steps To Reproduce
Steps to reproduce the behavior:
```
# nix-shell -p bitcoin
$ bitcoin-cli createwallet
error code: -32601
error message:
Method not found
```

### Expected behavior
```
# nix-shell -p bitcoin
$ bitcoin-cli createwallet
{
  "name": "",
  "warning": ""
}
```

### Notify maintainers

@prusnak @roconnor

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
plebhash@nixos  ~  nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.8, NixOS, 23.05 (Stoat), 23.05.5533.70bdadeb94ff`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.6`
 - channels(root): `"musnix, nixos-23.05"`
 - channels(bear): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/295444
