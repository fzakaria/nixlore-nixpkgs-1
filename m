From: "WesfunOfficial" <WesfunOfficial@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: Jellyfin 10.10.0 & Jellyfin-ffmeg 7.0.2-5
Date: Sun, 03 Nov 2024 23:28:59 +0000
Message-ID: <353537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/353537
X-GitHub-Login: WesfunOfficial
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. Be on NixOS 24.11pre698755.807e9154dcb1 (Vicuna) x86_64
2. Have Jellyfin & Jellyfin-ffmeg installed already
3. run sudo nixos-rebuild switch OR sudo nixos-rebuild switch --upgrade

### Build log
```
error: builder for '/nix/store/n9vd6qaiyzkyc8jf09ikr07k3vm9wxs2-jellyfin-ffmpeg-7.0.2-5.drv' failed with exit code 2
error: 1 dependencies of derivation '/nix/store/s13zkd4ln6pppk3za5hvl7iq47zk77pq-jellyfin-10.10.0.drv' failed to build
```
### Notify maintainers
**Jellyfin**
@nyanloutre
@minijackson
@purcell
@jojosch

**Jellyfin-FFMPEG**
@justinas

Last person to commit to both
@dotlambda
### Metadata

- system: `"x86_64-linux"`
 - host os: `Linux 6.11.5, NixOS, 24.11 (Vicuna), 24.11pre698755.807e9154dcb1`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.9`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/353537
