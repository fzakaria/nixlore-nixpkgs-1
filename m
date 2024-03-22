From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: python312 - ansible (problem during building)
Date: Fri, 22 Mar 2024 15:08:27 +0000
Message-ID: <298078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/298078
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Is not possible to build ansible python package

### Steps To Reproduce
Steps to reproduce the behavior:
1.
```
 environment.systemPackages = with pkgs; [
   (python312.withPackages(ps: with ps; [ polars pip pytest ansible ]))
];
```
2. sudo nixos-rebuild switch
3. Errors during build time

[python_ansible.log](https://github.com/NixOS/nixpkgs/files/14724393/python_ansible.log)

### Notify maintainers
This package has no maintainers

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```
kamilcynk@nixos  nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.22, NixOS, 24.05 (Uakari), 24.05pre598982.b06025f1533a`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.2`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/298078
