From: "majiru" <majiru@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: dolphin-emu
Date: Mon, 30 Oct 2023 00:38:58 +0000
Message-ID: <264274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/264274
X-GitHub-Login: majiru
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. build dolphin-emu on nixpkgs-unstable

### Build log

https://gist.github.com/majiru/ee787dd386f73170a050f7f17fd5b451

### Additional context

Add any other context about the problem here.

### Notify maintainers

@MP2E
@ashkitten 
@xfix 
@IvarWithoutBones 

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
output here
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/264274
