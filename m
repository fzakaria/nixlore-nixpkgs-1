From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: pkgsMusl.openexr_2
Date: Fri, 12 Jan 2024 18:37:52 +0000
Message-ID: <280555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/280555
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

1. nix build pkgsMusl.openexr_2

### Build log

![image](https://github.com/NixOS/nixpkgs/assets/5861043/f324b69d-d49a-48e1-971c-0d1215b86f8d)

Log file: [openexr_2.txt](https://github.com/NixOS/nixpkgs/files/13922808/openexr_2.txt)

### Additional context

* pkgsMusl.openexr_3 builds fine for Musl.
* https://github.com/NixOS/nixpkgs/pull/279949

### Notify maintainers

@paperdigits
Maybe @yu-re-ka @risicle ?

### Metadata

```console
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.71, NixOS, 24.05 (Uakari), 24.05.20240108.317484b`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - channels(root): `""`
 - channels(intj): `""`
 - nixpkgs: `/etc/nix/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/280555
