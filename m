From: "haruki7049" <haruki7049@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] appimage-run: add libthai
Date: Sat, 02 Dec 2023 00:57:57 +0000
Message-ID: <271170.r1760740737@nixpkgs.nixlore.dev>
In-Reply-To: <271170@nixpkgs.nixlore.dev>
References: <271170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271170#pullrequestreview-1760740737
X-GitHub-Login: haruki7049
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I cloned [SuperSamus/nixpkgs](https://github.com/SuperSamus/nixpkgs) and ran `git checkout appimage-libthai`

next, I ran below commands:
```bash
nix-build -E 'with import <nixpkgs> {}; callPackage ./package.nix {}'
./result/bin/immersed-vr
```
then I got this error:
```
Immersed: error while loading shared libraries: libthai.so.0: cannot open shared object file: No such file or directory
```
my environment is:
```md
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.64, NixOS, 23.11 (Tapir), 23.11.928.50aa30a13c4a`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
what can I do?
