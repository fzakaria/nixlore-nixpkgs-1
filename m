From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] emacs updater: trivialBuild -> melpaBuild
Date: Mon, 22 Jul 2024 03:16:55 +0000
Message-ID: <329008.c2241963850@nixpkgs.nixlore.dev>
In-Reply-To: <329008@nixpkgs.nixlore.dev>
References: <329008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329008#issuecomment-2241963850
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

  Full log (click to expand)
```text
$> master/pkgs/applications/editors/emacs/elisp-packages >$
./update-elpa

error:
       … while calling the 'import' builtin
         at «string»:1:2:
            1| (import <nixpkgs> {}).bashInteractive
             |  ^

       … while realising the context of a path

       … while calling the 'findFile' builtin
         at «string»:1:9:
            1| (import <nixpkgs> {}).bashInteractive
             |         ^

       error: file 'nixpkgs' was not found in the Nix search path (add it using $NIX_PATH or -I)
will use bash from your environment
this derivation will be built:
  /nix/store/n8z3cvgmq3pwzg5b46908jpgvdcgjrla-source.drv
building '/nix/store/n8z3cvgmq3pwzg5b46908jpgvdcgjrla-source.drv'...
sourcing setup hook '/nix/store/yq6n8b0mnk0qxzbs3ajsjcp8ziwqylrl-patchelf-0.15.0/nix-support/setup-hook'
sourcing setup hook '/nix/store/iks1pihvbilsh5sy8qvpd638k422w9i8-update-autotools-gnu-config-scripts-hook/nix-support/setup-hook'
sourcing setup hook '/nix/store/h9lc1dpi14z7is86ffhl3ld569138595-audit-tmpdir.sh'
sourcing setup hook '/nix/store/m54bmrhj6fqz8nds5zcj97w9s9bckc9v-compress-man-pages.sh'
sourcing setup hook '/nix/store/wgrbkkaldkrlrni33ccvm3b6vbxzb656-make-symlinks-relative.sh'
sourcing setup hook '/nix/store/5yzw0vhkyszf2d179m0qfkgxmp5wjjx4-move-docs.sh'
sourcing setup hook '/nix/store/fyaryjvghbkpfnsyw97hb3lyb37s1pd6-move-lib64.sh'
sourcing setup hook '/nix/store/kd4xwxjpjxi71jkm6ka0np72if9rm3y0-move-sbin.sh'
sourcing setup hook '/nix/store/pag6l61paj1dc9sv15l7bm5c17xn5kyk-move-systemd-user-units.sh'
sourcing setup hook '/nix/store/jivxp510zxakaaic7qkrb7v1dd2rdbw9-multiple-outputs.sh'
sourcing setup hook '/nix/store/ilaf1w22bxi6jsi45alhmvvdgy4ly3zs-patch-shebangs.sh'
sourcing setup hook '/nix/store/cickvswrvann041nqxb0rxilc46svw1n-prune-libtool-files.sh'
sourcing setup hook '/nix/store/xyff06pkhki3qy1ls77w10s0v79c9il0-reproducible-builds.sh'
sourcing setup hook '/nix/store/ngg1cv31c8c7bcm2n8ww4g06nq7s4zhm-set-source-date-epoch-to-latest.sh'
sourcing setup hook '/nix/store/gps9qrh99j7g02840wv5x78ykmz30byp-strip.sh'
exporting https://github.com/nix-community/emacs2nix.git (rev e5389c3d7be9c3af135f022d86c61767d41c364f) into /nix/store/xyb2gnlj8rivpknig8w0dmssh7rhnvn3-source
Initialized empty Git repository in /nix/store/xyb2gnlj8rivpknig8w0dmssh7rhnvn3-source/.git/
remote: Enumerating objects: 62, done.
remote: Counting objects: 100% (62/62), done.
remote: Compressing objects: 100% (57/57), done.
remote: Total 62 (delta 14), reused 27 (delta 1), pack-reused 0
Unpacking objects: 100% (62/62), 50.42 KiB | 1.94 MiB/s, done.
From https://github.com/nix-community/emacs2nix
 * branch            e5389c3d7be9c3af135f022d86c61767d41c364f -> FETCH_HEAD
Switched to a new branch 'fetchgit'
Submodule 'hnix' (https://github.com/jwiegley/hnix.git) registered for path 'hnix'
Cloning into '/nix/store/xyb2gnlj8rivpknig8w0dmssh7rhnvn3-source/hnix'...
remote: Enumerating objects: 412, done.        
remote: Counting objects: 100% (412/412), done.        
remote: Compressing objects: 100% (282/282), done.        
remote: Total 412 (delta 9), reused 302 (delta 5), pack-reused 0        
Receiving objects: 100% (412/412), 387.14 KiB | 941.00 KiB/s, done.
Resolving deltas: 100% (9/9), done.
remote: Total 0 (delta 0), reused 0 (delta 0), pack-reused 0
remote: Enumerating objects: 142, done.
remote: Counting objects: 100% (142/142), done.
remote: Compressing objects: 100% (73/73), done.
remote: Total 77 (delta 12), reused 20 (delta 0), pack-reused 0
Unpacking objects: 100% (77/77), 108.01 KiB | 4.91 MiB/s, done.
From https://github.com/jwiegley/hnix
 * branch            2828d32144acf5c6632f4fa088279b3a51032ea1 -> FETCH_HEAD
Submodule path 'hnix': checked out '2828d32144acf5c6632f4fa088279b3a51032ea1'
Submodule 'data/nix' (https://github.com/haskell-nix/nix) registered for path 'hnix/data/nix'
Cloning into '/nix/store/xyb2gnlj8rivpknig8w0dmssh7rhnvn3-source/hnix/data/nix'...
remote: Enumerating objects: 1056, done.        
remote: Counting objects: 100% (1056/1056), done.        
remote: Compressing objects: 100% (931/931), done.        
remote: Total 1056 (delta 18), reused 479 (delta 5), pack-reused 0        
Receiving objects: 100% (1056/1056), 1.30 MiB | 3.82 MiB/s, done.
Resolving deltas: 100% (18/18), done.
remote: Total 0 (delta 0), reused 0 (delta 0), pack-reused 0
remote: Enumerating objects: 779, done.
remote: Counting objects: 100% (779/779), done.
remote: Compressing objects: 100% (458/458), done.
remote: Total 485 (delta 244), reused 86 (delta 13), pack-reused 0
Receiving objects: 100% (485/485), 521.94 KiB | 2.01 MiB/s, done.
Resolving deltas: 100% (244/244), completed with 223 local objects.
From https://github.com/haskell-nix/nix
 * branch            c43033101cbba5f23e8b1165521a8a6e1eb082ea -> FETCH_HEAD
Submodule path 'hnix/data/nix': checked out 'c43033101cbba5f23e8b1165521a8a6e1eb082ea'
removing `.git'...
error:
       … while calling the 'import' builtin
         at /nix/store/xyb2gnlj8rivpknig8w0dmssh7rhnvn3-source/shell-fetch.nix:3:13:
            2|   emacs2nix = import ./default.nix;
            3|   nixpkgs = import <nixpkgs> {};
             |             ^
            4|

       … while realising the context of a path

       … while calling the 'findFile' builtin
         at /nix/store/xyb2gnlj8rivpknig8w0dmssh7rhnvn3-source/shell-fetch.nix:3:20:
            2|   emacs2nix = import ./default.nix;
            3|   nixpkgs = import <nixpkgs> {};
             |                    ^
            4|

       error: file 'nixpkgs' was not found in the Nix search path (add it using $NIX_PATH or -I)

```
If it is useful, my setup is on Bitbucket: https://bitbucket.org/anderson_torres/etc/src/trunk/
