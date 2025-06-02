From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/gnome/gcr-ssh-agent: init
Date: Mon, 02 Jun 2025 18:42:53 +0000
Message-ID: <379731.rc2121912145@nixpkgs.nixlore.dev>
In-Reply-To: <379731.rc2121809334@nixpkgs.nixlore.dev>
References: <379731@nixpkgs.nixlore.dev> <379731.rc2121809334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379731#discussion_r2121912145
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gcr/4.nix b/pkgs/development/libraries/gcr/4.nix

Weird. There's no /lib/systemd.

```
❯  nom build .#gcr_4.out --print-out-paths
Finished at 00:08:28 after 2s
/nix/store/6dd1m308alvs9cfmrix4pl5j1agagfsg-gcr-4.4.0.1

❯  tree /nix/store/6dd1m308alvs9cfmrix4pl5j1agagfsg-gcr-4.4.0.1
/nix/store/6dd1m308alvs9cfmrix4pl5j1agagfsg-gcr-4.4.0.1
├── lib
│   ├── girepository-1.0
│   │   ├── Gck-2.typelib
│   │   └── Gcr-4.typelib
│   ├── libgck-2.so -> libgck-2.so.2
│   ├── libgck-2.so.2 -> libgck-2.so.2.4.0
│   ├── libgck-2.so.2.4.0
│   ├── libgcr-4.so -> libgcr-4.so.4
│   ├── libgcr-4.so.4 -> libgcr-4.so.4.4.0
│   └── libgcr-4.so.4.4.0
├── libexec
│   └── gcr4-ssh-askpass
└── share
    └── locale
        ├── ab
        │   └── LC_MESSAGES
        │       └── gcr-4.mo
        ├── af
        │   └── LC_MESSAGES
        │       └── gcr-4.mo
        ├── ar
        │   └── LC_MESSAGES
        │       └── gcr-4.mo
        ├── as
        │   └── LC_MESSAGES
        │       └── gcr-4.mo
        ├── ast
        │   └── LC_MESSAGES
        │       └── gcr-4.mo
        ├── az
        │   └── LC_MESSAGES
        │       └── gcr-4.mo
        ├── be
        │   └── LC_MESSAGES
        │       └── gcr-4.mo
        ├── be@latin
        │   └── LC_MESSAGES
        │       └── gcr-4.mo
        ├── bg
        │   └── LC_MESSAGES
        │       └── gcr-4.mo
        ├── bn
        │   └── LC_MESSAGES
        │       └── gcr-4.mo
        ├── bn_IN
        │   └── LC_MESSAGES
        │       └── gcr-4.mo
        ├── bs
        │   └── LC_MESSAGES
        │       └── gcr-4.mo
        ├── ca
        │   └── LC_MESSAGES
        │       └── gcr-4.mo
        ├── ca@valencia
        │   └── LC_MESSAGES
        │       └── gcr-4.mo
        ├── ckb
        │   └── LC_MESSAGES
        │       └── gcr-4.mo
        ├── cs
        │   └── LC_MESSAGES
        │       └── gcr-4.mo
        ├── cy
        │   └── LC_MESSAGES
        │       └── gcr-4.mo
        ├── da
        │   └── LC_MESSAGES
        │       └── gcr-4.mo
        ├── de
        │   └── LC_MESSAGES
        │       └── gcr-4.mo
        ├── dz
        │   └── LC_MESSAGES
        │       └── gcr-4.mo
        ├── el
        │   └── LC_MESSAGES
        │       └── gcr-4.mo
        ├── en_CA
        │   └── LC_MESSAGES
        │       └── gcr-4.mo
        ├── en_GB
        │   └── LC_MESSAGES
        │       └── gcr-4.mo
        ├── en@shaw
        │   └── LC_MESSAGES
        │       └── gcr-4.mo
        ├── eo
        │   └── LC_MESSAGES
        │       └── gcr-4.mo
        ├── es
        │   └── LC_MESSAGES
        │       └── gcr-4.mo
        ├── et
        │   └── LC_MESSAGES
        │       └── gcr-4.mo
        ├── eu
        │   └── LC_MESSAGES
        │       └── gcr-4.mo
        ├── fa
        │   └── LC_MESSAGES
        │       └── gcr-4.mo
        ├── fi
        │   └── LC_MESSAGES
        │       └── gcr-4.mo
        ├── fr
        │   └── LC_MESSAGES
        │       └── gcr-4.mo
        ├── fur
        │   └── LC_MESSAGES
        │       └── gcr-4.mo
        ├── ga
        │   └── LC_MESSAGES
        │       └── gcr-4.mo
        ├── gl
        │   └── LC_MESSAGES
        │       └── gcr-4.mo
        ├── gu
        │   └── LC_MESSAGES
        │       └── gcr-4.mo
        ├── he
        │   └── LC_MESSAGES
        │       └── gcr-4.mo
        ├── hi
        │   └── LC_MESSAGES
        │       └── gcr-4.mo
        ├── hr
        │   └── LC_MESSAGES
        │       └── gcr-4.mo
        ├── hu
        │   └── LC_MESSAGES
        │       └── gcr-4.mo
        ├── id
        │   └── LC_MESSAGES
        │       └── gcr-4.mo
        ├── ie
        │   └── LC_MESSAGES
        │       └── gcr-4.mo
        ├── is
        │   └── LC_MESSAGES
        │       └── gcr-4.mo
        ├── it
        │   └── LC_MESSAGES
        │       └── gcr-4.mo
        ├── ja
        │   └── LC_MESSAGES
        │       └── gcr-4.mo
        ├── ka
        │   └── LC_MESSAGES
        │       └── gcr-4.mo
        ├── kab
        │   └── LC_MESSAGES
        │       └── gcr-4.mo
        ├── kk
        │   └── LC_MESSAGES
        │       └── gcr-4.mo
        ├── kn
        │   └── LC_MESSAGES
        │       └── gcr-4.mo
        ├── ko
        │   └── LC_MESSAGES
        │       └── gcr-4.mo
        ├── lt
        │   └── LC_MESSAGES
        │       └── gcr-4.mo
        ├── lv
        │   └── LC_MESSAGES
        │       └── gcr-4.mo
        ├── mai
        │   └── LC_MESSAGES
        │       └── gcr-4.mo
        ├── mg
        │   └── LC_MESSAGES
        │       └── gcr-4.mo
        ├── mk
        │   └── LC_MESSAGES
        │       └── gcr-4.mo
        ├── ml
        │   └── LC_MESSAGES
        │       └── gcr-4.mo
        ├── mn
        │   └── LC_MESSAGES
        │       └── gcr-4.mo
        ├── mr
        │   └── LC_MESSAGES
        │       └── gcr-4.mo
        ├── ms
        │   └── LC_MESSAGES
        │       └── gcr-4.mo
        ├── nb
        │   └── LC_MESSAGES
        │       └── gcr-4.mo
        ├── ne
        │   └── LC_MESSAGES
        │       └── gcr-4.mo
        ├── nl
        │   └── LC_MESSAGES
        │       └── gcr-4.mo
        ├── nn
        │   └── LC_MESSAGES
        │       └── gcr-4.mo
        ├── oc
        │   └── LC_MESSAGES
        │       └── gcr-4.mo
        ├── or
        │   └── LC_MESSAGES
        │       └── gcr-4.mo
        ├── pa
        │   └── LC_MESSAGES
        │       └── gcr-4.mo
        ├── pl
        │   └── LC_MESSAGES
        │       └── gcr-4.mo
        ├── pt
        │   └── LC_MESSAGES
        │       └── gcr-4.mo
        ├── pt_BR
        │   └── LC_MESSAGES
        │       └── gcr-4.mo
        ├── ro
        │   └── LC_MESSAGES
        │       └── gcr-4.mo
        ├── ru
        │   └── LC_MESSAGES
        │       └── gcr-4.mo
        ├── rw
        │   └── LC_MESSAGES
        │       └── gcr-4.mo
        ├── si
        │   └── LC_MESSAGES
        │       └── gcr-4.mo
        ├── sk
        │   └── LC_MESSAGES
        │       └── gcr-4.mo
        ├── sl
        │   └── LC_MESSAGES
        │       └── gcr-4.mo
        ├── sq
        │   └── LC_MESSAGES
        │       └── gcr-4.mo
        ├── sr
        │   └── LC_MESSAGES
        │       └── gcr-4.mo
        ├── sr@latin
        │   └── LC_MESSAGES
        │       └── gcr-4.mo
        ├── sv
        │   └── LC_MESSAGES
        │       └── gcr-4.mo
        ├── ta
        │   └── LC_MESSAGES
        │       └── gcr-4.mo
        ├── te
        │   └── LC_MESSAGES
        │       └── gcr-4.mo
        ├── tg
        │   └── LC_MESSAGES
        │       └── gcr-4.mo
        ├── th
        │   └── LC_MESSAGES
        │       └── gcr-4.mo
        ├── tr
        │   └── LC_MESSAGES
        │       └── gcr-4.mo
        ├── ug
        │   └── LC_MESSAGES
        │       └── gcr-4.mo
        ├── uk
        │   └── LC_MESSAGES
        │       └── gcr-4.mo
        ├── vi
        │   └── LC_MESSAGES
        │       └── gcr-4.mo
        ├── xh
        │   └── LC_MESSAGES
        │       └── gcr-4.mo
        ├── zh_CN
        │   └── LC_MESSAGES
        │       └── gcr-4.mo
        ├── zh_HK
        │   └── LC_MESSAGES
        │       └── gcr-4.mo
        └── zh_TW
            └── LC_MESSAGES
                └── gcr-4.mo

186 directories, 99 files
```
