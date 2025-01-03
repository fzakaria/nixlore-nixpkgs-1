From: "bitscoper" <bitscoper@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: social-engineer-toolkit Can't Run
Date: Fri, 03 Jan 2025 14:31:18 +0000
Message-ID: <370626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/370626
X-GitHub-Login: bitscoper
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Describe the Bug

1. Includes: https://github.com/NixOS/nixpkgs/issues/370621
2. Plus terminal shows me:
```
Traceback (most recent call last):
  File "/nix/store/crhvp7hpq7qnnw7z5bbvxysd2jqiyh6w-social-engineer-toolkit-8.0.3/bin/.setoolkit-wrapped", line 77, in <module>
    os.makedirs("src/logs/")
  File "<frozen os>", line 225, in makedirs
OSError: [Errno 30] Read-only file system: 'src/logs/'
```
## Steps to Reproduce

Steps to reproduce the behavior:

1. Install `social-engineer-toolkit`.
2. Run `sudo setoolkit`.

## Expected behavior

It should run.

## Metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.2-zen1, NixOS, 25.05 (Warbler), 25.05beta729683.88195a94f390`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.11`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

## Notify Maintainers

@emilytrau

---

Note for Maintainers: Please tag this issue in your PR.

---

---
GitHub: https://github.com/NixOS/nixpkgs/issues/370626
