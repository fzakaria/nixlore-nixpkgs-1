From: "nim65s" <nim65s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: libsForQt5.qt5.qtwebengine on aarch64-darwin
Date: Mon, 05 Aug 2024 15:00:07 +0000
Message-ID: <332495.c2269286433@nixpkgs.nixlore.dev>
In-Reply-To: <332495@nixpkgs.nixlore.dev>
References: <332495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/332495#issuecomment-2269286433
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

1. seems fine:

```nix
nix-repl> ffmpeg_7
«derivation /nix/store/k85p2s1rsrnl7pll17mwkb9k5pqa5q2c-ffmpeg-7.0.1.drv»
nix-repl> ffmpeg_7.version
"7.0.1"
nix-repl> ffmpeg_7.src.rev
"n7.0.1"
```

I'll try with `gn_args += use_system_ffmpeg=true` in `src/core/config/mac_osx.pri`
