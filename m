From: "mdorman" <mdorman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: cyanrip: only produces 0-length music
Date: Fri, 14 Jun 2024 12:56:34 +0000
Message-ID: <319821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/319821
X-GitHub-Login: mdorman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

When ripping a CD with `cyanrip -Q -s +6 -o flac,mp3`, though the appropriate files are created, they are all zero length.  This includes the `.log` and `.cue` files

### Steps To Reproduce
Steps to reproduce the behavior:
1. Execute `cyanrip` with an audio CD

### Expected behavior
Previously (6+ months ago), this would produce a properly ripped set of files.

### Additional context
This has been going on for months.  For the longest time I assumed that this was a problem with how I was using it, and I just used something else, but this seems like an issue with the `nixos` build (since I assume that 

### Notify maintainers

@zane

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
bash-5.2$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.9.2, NixOS, 24.11 (Vicuna), 24.11.20240613.5a817f2`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.2`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/cciv2bla476nkgpl6ss3da009phis38n-source`
 ```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/319821
