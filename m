From: "Philopateer2099" <Philopateer2099@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Spotify not working
Date: Tue, 24 Oct 2023 18:08:28 +0000
Message-ID: <263197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/263197
X-GitHub-Login: Philopateer2099
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
Spotify not working with the following error message
```
/home/philopater/.nix-profile/bin/spotify: /nix/store/1f50zvph1qkkamyqfffwkydlppqpzbl9-curl-8.3.0/lib/libcurl-gnutls.so.4: no version information available (required by /home/philopater/.nix-profile/bin/spotify)
/nix/store/1nhxbfy96p12w5nh8dmbc23a2xd1yyap-spicetify-catppuccin-mocha/share/spotify/.spotify-wrapped: /nix/store/1f50zvph1qkkamyqfffwkydlppqpzbl9-curl-8.3.0/lib/libcurl-gnutls.so.4: no version information available (required by /nix/store/1nhxbfy96p12w5nh8dmbc23a2xd1yyap-spicetify-catppuccin-mocha/share/spotify/.spotify-wrapped)
/nix/store/1nhxbfy96p12w5nh8dmbc23a2xd1yyap-spicetify-catppuccin-mocha/share/spotify/.spotify-wrapped: /nix/store/1f50zvph1qkkamyqfffwkydlppqpzbl9-curl-8.3.0/lib/libcurl-gnutls.so.4: no version information available (required by /nix/store/1nhxbfy96p12w5nh8dmbc23a2xd1yyap-spicetify-catppuccin-mocha/share/spotify/.spotify-wrapped)

(spotify:70572): GLib-GIO-CRITICAL **: 13:04:34.326: g_settings_schema_source_lookup: assertion 'source != NULL' failed
/proc/self/exe: /nix/store/1f50zvph1qkkamyqfffwkydlppqpzbl9-curl-8.3.0/lib/libcurl-gnutls.so.4: no version information available (required by /proc/self/exe)
Segmentation fault (core dumped)
```


### Steps to reproduce
Just install spotify in an unstable system


## Technical details

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
these 6 paths will be fetched (0.75 MiB download, 10.18 MiB unpacked):
  /nix/store/xfjqspcc9442hi0lm0szv3sw75zswvml-file-5.45
  /nix/store/pnndfnlqvbfj0m86q7dxnyk2lw88k6a8-gnu-config-2023-07-31
  /nix/store/2jp6cv2q4cgh91f5lp57p945rq98ldhr-gnumake-4.4.1
  /nix/store/ay0p9mbw1w3zkvwzx3c94xq7x8jrn9wq-patchelf-0.15.0
  /nix/store/3pfjacvdg9f491lfqc9qb2d0nknx73fb-stdenv-linux
  /nix/store/yllcj971mwa0rvgwvd876a52391m8s9y-update-autotools-gnu-config-scripts-hook
copying path '/nix/store/pnndfnlqvbfj0m86q7dxnyk2lw88k6a8-gnu-config-2023-07-31' from 'https://cache.nixos.org'...
copying path '/nix/store/xfjqspcc9442hi0lm0szv3sw75zswvml-file-5.45' from 'https://cache.nixos.org'...
copying path '/nix/store/2jp6cv2q4cgh91f5lp57p945rq98ldhr-gnumake-4.4.1' from 'https://cache.nixos.org'...
copying path '/nix/store/ay0p9mbw1w3zkvwzx3c94xq7x8jrn9wq-patchelf-0.15.0' from 'https://cache.nixos.org'...
copying path '/nix/store/yllcj971mwa0rvgwvd876a52391m8s9y-update-autotools-gnu-config-scripts-hook' from 'https://cache.nixos.org'...
copying path '/nix/store/3pfjacvdg9f491lfqc9qb2d0nknx73fb-stdenv-linux' from 'https://cache.nixos.org'...
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.58, NixOS, 23.11 (Tapir), 23.11.20231019.7c9cc5a`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.17.1`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/263197
