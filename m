From: "caryoscelus" <caryoscelus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: no option to build mpv with jack support?
Date: Tue, 06 Aug 2024 22:21:32 +0000
Message-ID: <332845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/332845
X-GitHub-Login: caryoscelus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

it seems like mpv is built w/o jack support and no option to change that

meanwhile, editing mpv default.nix to add jack support seems to work just fine (i did that w/o regard to flags hence no PR (yet)) so i wonder why it isn't enabled?

### Steps to reproduce

try jack-related option (as described in man which makes it confusing, especially since "-ao jack" doesn't fail), get "unrecognized option"

## Technical details

```
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.160-rt77, NixOS, 24.05 (Uakari), 24.05.3523.a633d89c6dc9`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.5`
 - channels(caryoscelus): `""`
 - channels(root): `"nixos-24.05, nixos-unstable"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/332845
