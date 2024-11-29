From: "0n-s" <0n-s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: libaom bin: please include `noise_model` & `photon_noise_table`.
Date: Fri, 29 Nov 2024 12:54:06 +0000
Message-ID: <360120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/360120
X-GitHub-Login: 0n-s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
These are programs in the libaom examples directory. They are quite useful for AV1's film grain feature.

- `noise_model` generates film grain tables based on a source & its denoised version, allowing it to work with almost any video's noise.
- `photon_noise_table` generates tables suitable for the photon noise that exists in recordings from a digital camera.

Please include them in the `bin` output.

Despite being from `libaom`, the tables these tools generate can be used by a variety of encoders (I believe SVT-AV1 & the newest version of x265 can, at least).

### Steps to reproduce
1. Install libaom.
2. The aforementioned binaries aren't available.

### Maintainer ping
@primeos
@kiloreux
@dandellion

## Technical details
```
 - system: `"x86_64-linux"`
 - host os: `Linux 6.11.5, NixOS, 24.11 (Vicuna), 24.11pre696981.18536bf04cd7`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.9`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/360120
