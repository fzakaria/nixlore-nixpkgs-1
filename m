From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libresplit: init at 0-unstable-2024-06-05
Date: Fri, 13 Sep 2024 22:37:56 +0000
Message-ID: <341396.r2304264532@nixpkgs.nixlore.dev>
In-Reply-To: <341396@nixpkgs.nixlore.dev>
References: <341396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341396#pullrequestreview-2304264532
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Result of `nixpkgs-review pr 341396` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- libresplit

Warning: empty dir found:  share/glib-2.0
```shell
$> tree results/libresplit/
results/libresplit/
├── bin
│   └── libresplit
└── share
    ├── applications
    │   └── libresplit.desktop
    ├── glib-2.0
    ├── gsettings-schemas
    │   └── libresplit-0-unstable-2024-06-05
    │       └── glib-2.0
    │           └── schemas
    │               ├── gschemas.compiled
    │               └── libresplit.gschema.xml
    └── icons
        └── hicolor
            ├── 128x128
            │   └── apps
            │       └── libresplit.png
            ├── 16x16
            │   └── apps
            │       └── libresplit.png
            ├── 22x22
            │   └── apps
            │       └── libresplit.png
            ├── 24x24
            │   └── apps
            │       └── libresplit.png
            ├── 256x256
            │   └── apps
            │       └── libresplit.png
            ├── 32x32
            │   └── apps
            │       └── libresplit.png
            ├── 36x36
            │   └── apps
            │       └── libresplit.png
            ├── 48x48
            │   └── apps
            │       └── libresplit.png
            ├── 512x512
            │   └── apps
            │       └── libresplit.png
            ├── 64x64
            │   └── apps
            │       └── libresplit.png
            ├── 72x72
            │   └── apps
            │       └── libresplit.png
            └── 96x96
                └── apps
                    └── libresplit.png

35 directories, 16 files
```

Reviewed-by: AndersonTorres <AndersonTorres@users.noreply.github.com>
