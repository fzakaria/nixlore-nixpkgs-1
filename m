From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] playerctl: enable zsh completions
Date: Tue, 10 Sep 2024 17:44:08 +0000
Message-ID: <341057.r2293248336@nixpkgs.nixlore.dev>
In-Reply-To: <341057@nixpkgs.nixlore.dev>
References: <341057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341057#pullrequestreview-2293248336
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Works!

```console
$ tree results/playerctl/
results/playerctl/
├── bin
│   ├── playerctl
│   └── playerctld
├── include
│   └── playerctl
│       ├── playerctl-enum-types.h
│       ├── playerctl.h
│       ├── playerctl-player.h
│       ├── playerctl-player-manager.h
│       ├── playerctl-player-name.h
│       └── playerctl-version.h
├── lib
│   ├── girepository-1.0
│   │   └── Playerctl-2.0.typelib
│   ├── libplayerctl.so -> libplayerctl.so.2
│   ├── libplayerctl.so.2 -> libplayerctl.so.2.4.1
│   ├── libplayerctl.so.2.4.1
│   └── pkgconfig
│       └── playerctl.pc
└── share
    ├── bash-completion
    │   └── completions
    │       └── playerctl.bash
    ├── dbus-1
    │   └── services
    │       └── org.mpris.MediaPlayer2.playerctld.service
    ├── gir-1.0
    │   └── Playerctl-2.0.gir
    ├── man
    │   └── man1
    │       └── playerctl.1.gz
    └── zsh
        └── site-functions
            └── _playerctl

17 directories, 18 files
```

Reviewed-by: Scrumplex <Scrumplex@users.noreply.github.com>
