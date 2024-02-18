From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tidal-hifi: 5.8.0 -> 5.9.0
Date: Sun, 18 Feb 2024 14:06:49 +0000
Message-ID: <288485.c1951336037@nixpkgs.nixlore.dev>
In-Reply-To: <288485@nixpkgs.nixlore.dev>
References: <288485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288485#issuecomment-1951336037
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like an upstream issue:

before
```
result/share/icons/
└── hicolor
    ├── 128x128
    │   └── apps
    │       └── tidal-hifi.png
    ├── 16x16
    │   └── apps
    │       └── tidal-hifi.png
    ├── 22x22
    │   └── apps
    │       └── tidal-hifi.png
    ├── 24x24
    │   └── apps
    │       └── tidal-hifi.png
    ├── 256x256
    │   └── apps
    │       └── tidal-hifi.png
    ├── 32x32
    │   └── apps
    │       └── tidal-hifi.png
    ├── 384x384
    │   └── apps
    │       └── tidal-hifi.png
    ├── 48x48
    │   └── apps
    │       └── tidal-hifi.png
    └── 64x64
        └── apps
            └── tidal-hifi.png
```

after
```
result/share/icons/
└── hicolor
    └── 0x0
        └── apps
            └── tidal-hifi.png
```
