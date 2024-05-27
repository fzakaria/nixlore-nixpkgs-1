From: "thyTwilightGoth" <thyTwilightGoth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Unable to apply a overlay to my system, unsure if bug or unclear documentation.
Date: Mon, 27 May 2024 21:19:20 +0000
Message-ID: <315193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/315193
X-GitHub-Login: thyTwilightGoth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Following the documentation as best as I could understand it, I attempted to apply an overlay in my configuration.nix file. What I expected was my overlay to apply, instead I am getting an error in modules.nix.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Follow the documentation to use nixpkg.overlay: [https://wiki.nixos.org/wiki/Overlays](https://wiki.nixos.org/wiki/Overlays)
2. Add the overlay to configuration.nix
3. Watch as you get an error in modules.nix on line 320 char's 9 and 18

### Expected behavior
My overlay applies without issue

### Screenshots
![Screenshot_20240527_140630](https://github.com/NixOS/nixpkgs/assets/14948037/b65a9151-3f2e-4d15-82d3-4e6a72791966)
Yes I know it is messy, I'll clean it up eventually.
![Screenshot_20240527_140659](https://github.com/NixOS/nixpkgs/assets/14948037/421b1242-06fa-43c8-9d59-e50c57d34b03)


### Notify maintainers
@stuebinm

### Metadata
```
these 6 paths will be fetched (0.75 MiB download, 10.19 MiB unpacked):
  /nix/store/my4dqv1w8pd9nsibl2cz2dkqwpayy22l-file-5.45
  /nix/store/8zkvw6pp16pzm6likh1grk28y9q9gp0f-gnu-config-2023-09-19
  /nix/store/wnyzkpp94dg9s4iky7pd5lrx5x4blq2s-gnumake-4.4.1
  /nix/store/556d870m1xjnym3jnsp9bvjgph4cclrj-patchelf-0.15.0
  /nix/store/1li91c82qsx7gias5jypzw9ypwjrqc6i-stdenv-linux
  /nix/store/v1z5idckqpjs263pxvxmhfx5wxyybhjq-update-autotools-gnu-config-scripts-hook
copying path '/nix/store/8zkvw6pp16pzm6likh1grk28y9q9gp0f-gnu-config-2023-09-19' from 'https://cache.nixos.org'...
copying path '/nix/store/my4dqv1w8pd9nsibl2cz2dkqwpayy22l-file-5.45' from 'https://cache.nixos.org'...
copying path '/nix/store/wnyzkpp94dg9s4iky7pd5lrx5x4blq2s-gnumake-4.4.1' from 'https://cache.nixos.org'...
copying path '/nix/store/556d870m1xjnym3jnsp9bvjgph4cclrj-patchelf-0.15.0' from 'https://cache.nixos.org'...
copying path '/nix/store/v1z5idckqpjs263pxvxmhfx5wxyybhjq-update-autotools-gnu-config-scripts-hook' from 'https://cache.nixos.org'...
copying path '/nix/store/1li91c82qsx7gias5jypzw9ypwjrqc6i-stdenv-linux' from 'https://cache.nixos.org'...
 - system: `"x86_64-linux"`
 - host os: `Linux 6.8.6-zen1, NixOS, 23.11 (Tapir), 23.11.7313.9d29cd266ceb`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - channels(root): `"nixos-23.11, nixos-unstable"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
 ```

[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
```
` - system: `"x86_64-linux"`
 - host os: `Linux 6.8.6-zen1, NixOS, 23.11 (Tapir), 23.11.7313.9d29cd266ceb`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - channels(root): `"nixos-23.11, nixos-unstable"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

Edit: Made sure the hyperlink worked properly.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/315193
