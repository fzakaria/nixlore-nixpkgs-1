From: "MisileLab" <MisileLab@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: exodus ("The requested URL returned error: 403")
Date: Wed, 22 May 2024 02:40:00 +0000
Message-ID: <313548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/313548
X-GitHub-Login: MisileLab
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. `nix-shell -p exodus`

### Build log

```
warning: Nix search path entry '~/.nix-defexpr/channels' does not exist, ignoring
these 2 derivations will be built:
  /nix/store/d9h7f1a0ydal45lfzj4n9zrxrjd3s8iq-exodus-linux-x64-24.19.4.zip.drv
  /nix/store/xp499akqlv08xd5dpnszq0zvyfcjiigv-exodus-24.19.4.drv
these 18 paths will be fetched (4.84 MiB download, 17.73 MiB unpacked):
  /nix/store/z132pby4dx662gvcfykgfsfggn3kclx1-chromium-codecs-ffmpeg-extra-114023
  /nix/store/alp05x2ma1a1fygwr8khvqjjv7smrgcf-curl-8.7.1
  /nix/store/q26nv2wbmq5cnclf55hcyxq219kypr46-curl-8.7.1-bin
  /nix/store/dlb6sdppk3rncyl62l2a68q65aix7a19-curl-8.7.1-dev
  /nix/store/jr705zwbcwdp85q3q2vb2000kxkk08ad-curl-8.7.1-man
  /nix/store/25v8vyzmzky6qxbyqd53fk7b9w4krkc5-libkrb5-1.21.2
  /nix/store/15k0s0adnpkgws9yhlafba10xymc4298-libkrb5-1.21.2-dev
  /nix/store/697s9c6xjzk6jvyrq4zd4mpxvj8yy7aq-libssh2-1.11.0
  /nix/store/z2i06bxn71h23yn91rppmf4gp67fi0zh-libssh2-1.11.0-dev
  /nix/store/8c1926y0snsm1zzr9c6ykqyh4q2fyp4g-libxshmfence-1.3.2
  /nix/store/g0glbvdlp9ia1dii0hmnaxacm15vphq0-mirrors-list
  /nix/store/s0i8awy71hx98f86flsmddkql2cyiqqg-nghttp2-1.61.0
  /nix/store/6x5nz7z9ik0zanpba9gi6r7qf51ids63-nghttp2-1.61.0-dev
  /nix/store/q6mjsm84awr1l9qw8xv8rdwzll45cxbz-nghttp2-1.61.0-lib
  /nix/store/dlm0bdz7i7n8q9qazbxcr89msxr9qg3n-openssl-3.0.13
  /nix/store/9352z49flwmpwz82zd4avghkbbdv4z30-openssl-3.0.13-bin
  /nix/store/f5gss0b7m7iyy4wbv7q738bcn7zj59l4-openssl-3.0.13-dev
  /nix/store/3l6hh2j4r7d0izq7gmaiv795mrbmcwar-xorg-sys-opengl-3
copying path '/nix/store/z132pby4dx662gvcfykgfsfggn3kclx1-chromium-codecs-ffmpeg-extra-114023' from 'https://cache.nixos.org'...
copying path '/nix/store/8c1926y0snsm1zzr9c6ykqyh4q2fyp4g-libxshmfence-1.3.2' from 'https://cache.nixos.org'...
copying path '/nix/store/3l6hh2j4r7d0izq7gmaiv795mrbmcwar-xorg-sys-opengl-3' from 'https://cache.nixos.org'...
copying path '/nix/store/g0glbvdlp9ia1dii0hmnaxacm15vphq0-mirrors-list' from 'https://cache.nixos.org'...
copying path '/nix/store/jr705zwbcwdp85q3q2vb2000kxkk08ad-curl-8.7.1-man' from 'https://cache.nixos.org'...
copying path '/nix/store/s0i8awy71hx98f86flsmddkql2cyiqqg-nghttp2-1.61.0' from 'https://cache.nixos.org'...
copying path '/nix/store/25v8vyzmzky6qxbyqd53fk7b9w4krkc5-libkrb5-1.21.2' from 'https://cache.nixos.org'...
copying path '/nix/store/q6mjsm84awr1l9qw8xv8rdwzll45cxbz-nghttp2-1.61.0-lib' from 'https://cache.nixos.org'...
copying path '/nix/store/dlm0bdz7i7n8q9qazbxcr89msxr9qg3n-openssl-3.0.13' from 'https://cache.nixos.org'...
copying path '/nix/store/6x5nz7z9ik0zanpba9gi6r7qf51ids63-nghttp2-1.61.0-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/15k0s0adnpkgws9yhlafba10xymc4298-libkrb5-1.21.2-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/697s9c6xjzk6jvyrq4zd4mpxvj8yy7aq-libssh2-1.11.0' from 'https://cache.nixos.org'...
copying path '/nix/store/9352z49flwmpwz82zd4avghkbbdv4z30-openssl-3.0.13-bin' from 'https://cache.nixos.org'...
copying path '/nix/store/alp05x2ma1a1fygwr8khvqjjv7smrgcf-curl-8.7.1' from 'https://cache.nixos.org'...
copying path '/nix/store/f5gss0b7m7iyy4wbv7q738bcn7zj59l4-openssl-3.0.13-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/q26nv2wbmq5cnclf55hcyxq219kypr46-curl-8.7.1-bin' from 'https://cache.nixos.org'...
copying path '/nix/store/z2i06bxn71h23yn91rppmf4gp67fi0zh-libssh2-1.11.0-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/dlb6sdppk3rncyl62l2a68q65aix7a19-curl-8.7.1-dev' from 'https://cache.nixos.org'...
building '/nix/store/d9h7f1a0ydal45lfzj4n9zrxrjd3s8iq-exodus-linux-x64-24.19.4.zip.drv'...

trying https://downloads.exodus.com/releases/exodus-linux-x64-24.19.4.zip
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
  0 15993    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
curl: (56) The requested URL returned error: 403
error: cannot download exodus-linux-x64-24.19.4.zip from any mirror
error: builder for '/nix/store/d9h7f1a0ydal45lfzj4n9zrxrjd3s8iq-exodus-linux-x64-24.19.4.zip.drv' failed with exit code 1;
       last 7 log lines:
       >
       > trying https://downloads.exodus.com/releases/exodus-linux-x64-24.19.4.zip
       >   % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
       >                                  Dload  Upload   Total   Spent    Left  Speed
       >   0 15993    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
       > curl: (56) The requested URL returned error: 403
       > error: cannot download exodus-linux-x64-24.19.4.zip from any mirror
       For full logs, run 'nix log /nix/store/d9h7f1a0ydal45lfzj4n9zrxrjd3s8iq-exodus-linux-x64-24.19.4.zip.drv'.
error: 1 dependencies of derivation '/nix/store/xp499akqlv08xd5dpnszq0zvyfcjiigv-exodus-24.19.4.drv' failed to build
```

### Additional context
I'm on nixos-unstable.

### Notify maintainers
@mmahut @rople380 @Craftzman7 

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
warning: Nix search path entry '~/.nix-defexpr/channels' does not exist, ignoring
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.31, NixOS, 24.05 (Uakari), 24.05.20240520.5a5ac83`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.2`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/d2s8k5b83sqabpqnaikrzpl64p5w85ns-source`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/313548
