From: "kreatoo" <kreatoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ryubing: noBrokenSymlinks: found 1 dangling symlinks and 0 reflexive symlinks on aarch64-darwin
Date: Wed, 19 Mar 2025 19:38:35 +0000
Message-ID: <391360.c2737879542@nixpkgs.nixlore.dev>
In-Reply-To: <391360@nixpkgs.nixlore.dev>
References: <391360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/391360#issuecomment-2737879542
X-GitHub-Login: kreatoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
result/lib/
├── libsndio.7.3.dylib
├── libsndio.dylib -> libsndio.7.3.dylib
├── pkgconfig
│   └── sndio.pc
└── systemd
    └── system
        └── sndiod.service

4 directories, 4 files
```
Looks like this
