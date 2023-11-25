From: "mcdonc" <mcdonc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Firefox 120 various crashes
Date: Sat, 25 Nov 2023 13:27:42 +0000
Message-ID: <269887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/269887
X-GitHub-Login: mcdonc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Clicking on an image in a Mastodon post causes Firefox to crash under Nix packaging of Firefox 120, pulling up the crashreporter dialog.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Install firefox 120.
2. Visit https://chattingdarkly.org/@chrism/111440520427357590
3. Click on the image of the christmas tree.

### Expected behavior
The image should be enlarged.  Instead, the crashreporter dialog comes up.

To work around the problem, I reverted to 119.1

### Additional context
Variations on other crashes under Firefox 120 have been reported on Mastodon from other folks, probably related to the same underlying issue.  See https://fosstodon.org/@adingbatponder/111470803473750038

### Notify maintainers
@lovesegfault @hexa

### Metadata
```console
❯ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.62, NixOS, 23.05 (Stoat), 23.05.20231122.8f11807`
 - multi-user?: `yes`
 - sandbox: `relaxed`
 - version: `nix-env (Nix) 2.15.3`
 - channels(root): `"nixos-23.05, unstable"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/269887
