From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: foot: missing icon
Date: Fri, 08 Mar 2024 21:32:03 +0000
Message-ID: <294355.c1986449327@nixpkgs.nixlore.dev>
In-Reply-To: <294355@nixpkgs.nixlore.dev>
References: <294355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/294355#issuecomment-1986449327
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's in the output of `github:nixos/nixpkgs/9df3e30ce24fd28c7b3e2de0d986769db5d6225d#foot` (Which is the checkout mentioned in the metadata):

```
./
├── bin
│   ├── foot
│   └── footclient
├── etc
│   └── xdg
│       └── foot
│           └── foot.ini
├── lib
│   └── systemd
│       └── user -> ../../share/systemd/user
└── share
    ├── applications
    │   ├── org.codeberg.dnkl.footclient.desktop
    │   ├── org.codeberg.dnkl.foot.desktop
    │   └── org.codeberg.dnkl.foot-server.desktop
    ├── bash-completion
    │   └── completions
    │       ├── foot
    │       └── footclient
    ├── doc
    │   └── foot
    │       ├── CHANGELOG.md
    │       ├── LICENSE
    │       └── README.md
    ├── fish
    │   └── vendor_completions.d
    │       └── foot.fish
    ├── icons
    │   └── hicolor
    │       ├── 48x48
    │       │   └── apps
    │       │       └── foot.png
    │       └── scalable
    │           └── apps
    │               └── foot.svg
    ├── man
    │   ├── man1
    │   │   ├── foot.1.gz
    │   │   └── footclient.1.gz
    │   ├── man5
    │   │   └── foot.ini.5.gz
    │   └── man7
    │       └── foot-ctlseqs.7.gz
    ├── systemd
    │   └── user
    │       ├── foot-server.service
    │       └── foot-server.socket
    └── zsh
        └── site-functions
            ├── _foot
            └── _footclient
```

Yes, may be related to plasma6.
