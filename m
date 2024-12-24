From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pfetch: 0.6.0 -> 1.7.0
Date: Tue, 24 Dec 2024 06:41:54 +0000
Message-ID: <367570.c2560731070@nixpkgs.nixlore.dev>
In-Reply-To: <367570@nixpkgs.nixlore.dev>
References: <367570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367570#issuecomment-2560731070
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

# [nixpkgs-reviewd](https://github.com/phanirithvij/nixpkgs-reviewd) workflow finished

**Status and logs**: https://github.com/phanirithvij/nixpkgs-reviewd/actions/runs/12477746581

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 367570`

---
### `x86_64-darwin`

  :white_check_mark: 1 package built:

- pfetch

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 367570`

---
### `aarch64-darwin`

  :white_check_mark: 1 package built:

- pfetch

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 367570`

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- pfetch

---

### `aarch64-linux`
```console
$ nix-build -A pkgsCross.aarch64-multiplatform.pfetch
/nix/store/cxd4yvv1v1hwia8d21n2kh64l6ga0b3s-pfetch-1.7.0
$ ./result/bin/pfetch
  \\  \\ //     rithvij@iron
 ==\\__\\/ //   os     NixOS 25.05 (Warbler)
   //   \\//    host   Inspiron 7570
==//     //==   kernel 6.6.66
 //\\___//      uptime 20h 53m
// /\\  \\==    pkgs   2787
  // \\  \\     memory 5699M / 15736M
```
