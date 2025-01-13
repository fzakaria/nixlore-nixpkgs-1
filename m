From: "bitscoper" <bitscoper@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `butt` Does Not Recognise `fdk_aac`
Date: Mon, 13 Jan 2025 10:50:10 +0000
Message-ID: <373411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/373411
X-GitHub-Login: bitscoper
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Describe the Bug

The software reports `libfdk-aac-2.dll not loaded` (on the GUI) and `choice_rec_aac_bitrate_mode_cb: Illegal value` (on the terminal), even though `fdk_aac` is installed.

## Steps to Reproduce

Steps to reproduce the behavior:

1. Install and run `butt`.
2. **Settings** button > **Audio** tab > Under both **Streaming** and **Recording** sections > **Gear** (Settings) icons > **AAC** tab.
3. Try to change the **Bitrate Mode** dropdown from `CBR (default)` to `VBR`.

## Expected Behavior

The option should accept the `VBR` option without any error.

## Metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.2-zen1, NixOS, 25.05 (Warbler), 25.05beta736170.130595eba610`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.11`
 - channels(root): `"android-nixpkgs, nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

## Notify Maintainers

@ehmry

---

Note for Maintainers: Please tag this issue in your PR.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/373411
