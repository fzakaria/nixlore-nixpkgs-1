From: "kido5217" <kido5217@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: pngout
Date: Wed, 23 Apr 2025 09:18:47 +0000
Message-ID: <401076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/401076
X-GitHub-Login: kido5217
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (24.11)

### Steps to reproduce

```bash
env NIXPKGS_ALLOW_UNFREE=1 nix-shell -p pngout
```

### Can Hydra reproduce this build failure?

No, Hydra cannot reproduce this build failure.

### Link to Hydra build job

_No response_

### Relevant log output

```console
[kido@seyda-neen:~]$ env NIXPKGS_ALLOW_UNFREE=1 nix-shell -p pngout
these 2 derivations will be built:
  /nix/store/bwzmcwwm645w67y8msa7wi5cikjz58jw-pngout-20200115-linux.tar.gz.drv
  /nix/store/viff61p0s9liy314ldfjvd52kfh9w1fp-pngout-20200115.drv
these 17 paths will be fetched (4.65 MiB download, 17.75 MiB unpacked):
  /nix/store/lgfp6sl5hpykmld29rqvi9pam8ji8k24-curl-8.12.1
  /nix/store/8qf68jid6rr2f4c8ppyp0ixdlv0axnpn-curl-8.12.1-bin
  /nix/store/04shrm4bvxw1yam87da7y9k872kqn777-curl-8.12.1-dev
  /nix/store/swnhrfysvmwjvibcafm0im377pcfs80v-curl-8.12.1-man
  /nix/store/n6zw4496n0bd9r6gjwkjmf5ja6757q32-krb5-1.21.3
  /nix/store/zfk4v9lxal3ch98qnf7zlciwgmk4w1ij-krb5-1.21.3-dev
  /nix/store/bhvah40258cfi5sj1wiy2zmdn5xgj4m1-krb5-1.21.3-lib
  /nix/store/qmz79v7x18zmi6g2iagxwazqfwbxzhra-libssh2-1.11.1
  /nix/store/0rg4nqym82ngd29dy8qm1bggm94dkry3-libssh2-1.11.1-dev
  /nix/store/5ahjfkydg49xvbr3vghhv317prgspnf3-mirrors-list
  /nix/store/970fk2m63qra4ybkpp99rw7mld9fphlv-nghttp2-1.64.0
  /nix/store/w8xb93nwhnhlkqd9kwahkzqvbg98qs74-nghttp2-1.64.0-dev
  /nix/store/1w5jm9zaxwr5b8nvh41c7iz236my185m-nghttp2-1.64.0-lib
  /nix/store/isk8l71r4d1nl39mpv92ank2rs4cx3w9-openssl-3.3.3
  /nix/store/09pyjyjdr5mwmki9gb0yf809l54xr8p2-openssl-3.3.3-bin
  /nix/store/hgq0ircylcm0mx6y7ml9chcbwgrz9xg7-openssl-3.3.3-dev
  /nix/store/ccrjbcfl5zcdp0n5mh69f4airrb9g8m4-zlib-1.3.1-dev
copying path '/nix/store/5ahjfkydg49xvbr3vghhv317prgspnf3-mirrors-list' from 'https://cache.nixos.org'...
copying path '/nix/store/swnhrfysvmwjvibcafm0im377pcfs80v-curl-8.12.1-man' from 'https://cache.nixos.org'...
copying path '/nix/store/970fk2m63qra4ybkpp99rw7mld9fphlv-nghttp2-1.64.0' from 'https://cache.nixos.org'...
copying path '/nix/store/1w5jm9zaxwr5b8nvh41c7iz236my185m-nghttp2-1.64.0-lib' from 'https://cache.nixos.org'...
copying path '/nix/store/isk8l71r4d1nl39mpv92ank2rs4cx3w9-openssl-3.3.3' from 'https://cache.nixos.org'...
copying path '/nix/store/ccrjbcfl5zcdp0n5mh69f4airrb9g8m4-zlib-1.3.1-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/w8xb93nwhnhlkqd9kwahkzqvbg98qs74-nghttp2-1.64.0-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/bhvah40258cfi5sj1wiy2zmdn5xgj4m1-krb5-1.21.3-lib' from 'https://cache.nixos.org'...
copying path '/nix/store/qmz79v7x18zmi6g2iagxwazqfwbxzhra-libssh2-1.11.1' from 'https://cache.nixos.org'...
copying path '/nix/store/09pyjyjdr5mwmki9gb0yf809l54xr8p2-openssl-3.3.3-bin' from 'https://cache.nixos.org'...
copying path '/nix/store/hgq0ircylcm0mx6y7ml9chcbwgrz9xg7-openssl-3.3.3-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/lgfp6sl5hpykmld29rqvi9pam8ji8k24-curl-8.12.1' from 'https://cache.nixos.org'...
copying path '/nix/store/n6zw4496n0bd9r6gjwkjmf5ja6757q32-krb5-1.21.3' from 'https://cache.nixos.org'...
copying path '/nix/store/0rg4nqym82ngd29dy8qm1bggm94dkry3-libssh2-1.11.1-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/8qf68jid6rr2f4c8ppyp0ixdlv0axnpn-curl-8.12.1-bin' from 'https://cache.nixos.org'...
copying path '/nix/store/zfk4v9lxal3ch98qnf7zlciwgmk4w1ij-krb5-1.21.3-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/04shrm4bvxw1yam87da7y9k872kqn777-curl-8.12.1-dev' from 'https://cache.nixos.org'...
building '/nix/store/bwzmcwwm645w67y8msa7wi5cikjz58jw-pngout-20200115-linux.tar.gz.drv'...

trying http://static.jonof.id.au/dl/kenutils/pngout-20200115-linux.tar.gz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100   771  100   771    0     0    713      0  0:00:01  0:00:01 --:--:--   713
  0     0    0     0    0     0      0      0 --:--:--  0:00:02 --:--:--     0
curl: (22) The requested URL returned error: 404
error: cannot download pngout-20200115-linux.tar.gz from any mirror
error: builder for '/nix/store/bwzmcwwm645w67y8msa7wi5cikjz58jw-pngout-20200115-linux.tar.gz.drv' failed with exit code 1;
       last 8 log lines:
       >
       > trying http://static.jonof.id.au/dl/kenutils/pngout-20200115-linux.tar.gz
       >   % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
       >                                  Dload  Upload   Total   Spent    Left  Speed
       > 100   771  100   771    0     0    713      0  0:00:01  0:00:01 --:--:--   713
       >   0     0    0     0    0     0      0      0 --:--:--  0:00:02 --:--:--     0
       > curl: (22) The requested URL returned error: 404
       > error: cannot download pngout-20200115-linux.tar.gz from any mirror
       For full logs, run 'nix log /nix/store/bwzmcwwm645w67y8msa7wi5cikjz58jw-pngout-20200115-linux.tar.gz.drv'.
error: 1 dependencies of derivation '/nix/store/viff61p0s9liy314ldfjvd52kfh9w1fp-pngout-20200115.drv' failed to build
```

### Additional context

URL has changed.
nixpkgs use:

```
http://static.jonof.id.au/dl/kenutils/pngout-${version}-${download.extension}
```

Correct one:

```
https://www.jonof.id.au/files/kenutils/pngout-20200115-linux.tar.gz
```

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.87, NixOS, 24.11 (Vicuna), 24.11.716947.26d499fc9f1d`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.14`
 - channels(root): `"nixos-24.11"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

### Notify maintainers

@svanderburg

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+build+failure%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/401076
