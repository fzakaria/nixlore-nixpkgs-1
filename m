From: "pcasaretto" <pcasaretto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Imhex darwin
Date: Sat, 27 Jul 2024 22:16:01 +0000
Message-ID: <330303.c2254268141@nixpkgs.nixlore.dev>
In-Reply-To: <330303@nixpkgs.nixlore.dev>
References: <330303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330303#issuecomment-2254268141
X-GitHub-Login: pcasaretto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Partial success. Still missing some stuff.
I've also taken the opportunity to add a `makeWrapper` call.

```
❯ tree -L 1 /nix/store/ja7j1jbk2frhslfgh934x47j0l0c5gcv-imhex-1.35.4/Applications/imhex.app/Contents/MacOS/
/nix/store/ja7j1jbk2frhslfgh934x47j0l0c5gcv-imhex-1.35.4/Applications/imhex.app/Contents/MacOS/
├── constants
├── encodings
├── imhex
├── imhex-updater
├── includes
├── magic
├── patterns
└── plugins

7 directories, 2 files
❯ tree -L 1 /Volumes/ImHex/ImHex.app/Contents/MacOS/
/Volumes/ImHex/ImHex.app/Contents/MacOS/
├── constants
├── encodings
├── fonts.hexpluglib
├── imhex
├── imhex-updater
├── includes
├── magic
├── nodes
├── patterns
├── plugins
└── ui.hexpluglib

8 directories, 4 files
```

I'm going to investigate a little further but we are really close.
