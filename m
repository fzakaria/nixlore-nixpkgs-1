From: "JaydenElliott" <JaydenElliott@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Tofi package segmentation fault
Date: Sat, 17 Feb 2024 09:07:27 +0000
Message-ID: <289495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/289495
X-GitHub-Login: JaydenElliott
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
`Tofi` package will error ` 8451 segmentation fault (core dumped)  tofi` when run.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Ensure you are using wayland
2. `nix-shell -p tofi`
3. run `tofi`

### Notify maintainers
@fbergroth :pray: 

### Metadata

```console
- system: `"x86_64-linux"`
 - host os: `Linux 6.1.73, NixOS, 24.05 (Uakari), 24.05.20240117.842d9d8`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/289495
