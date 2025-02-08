From: "lunik1" <lunik1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: libcryptopp.pc missing from cryptopp output
Date: Sat, 08 Feb 2025 13:01:56 +0000
Message-ID: <380355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/380355
X-GitHub-Login: lunik1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `cryptopp` package [asks for the `libcryptopp.pc` pkg-config file to be built](https://github.com/NixOS/nixpkgs/blob/f5a32fa27df91dfc4b762671a0e0a859a8a0058f/pkgs/by-name/cr/cryptopp/package.nix#L41C84-L41C98), but it does not appear in the output:
```
$ tree result
result
└── lib
    ├── libcryptopp.so -> libcryptopp.so.8.9.0
    ├── libcryptopp.so.8 -> libcryptopp.so.8.9.0
    └── libcryptopp.so.8.9.0
```


**Nixpkgs version**

Unstable

**Steps to reproduce**
1. Build `libcryptopp`

**System metadata**
 - system: `"x86_64-linux"`
 - host os: `Linux 6.13.0, NixOS, 25.05 (Warbler), 25.05.20250129.9d3ae80`
 - multi-user?: `yes`
 - sandbox: `relaxed`
 - version: `nix-env (Nix) 2.24.12`
 - channels(lunik1): `""`
 - nixpkgs: `/nix/store/pgg4vm83q0kr4hxzcwhdgdiv2yfnh3dw-source`

**Notify maintainers**
@c0bw3b

---
GitHub: https://github.com/NixOS/nixpkgs/issues/380355
