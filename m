From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tauon: 7.9.0 -> 8.0.1
Date: Wed, 14 May 2025 17:23:19 +0000
Message-ID: <405753.c2880992559@nixpkgs.nixlore.dev>
In-Reply-To: <405753@nixpkgs.nixlore.dev>
References: <405753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405753#issuecomment-2880992559
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

on [darwin ofborg](https://logs.ofborg.org/?key=nixos/nixpkgs.405753&attempt_id=d7230a7e-a366-463c-8823-18361b173e78):
```
OSError: dlopen(/nix/store/vywskmfkwb412cm7r6ryq1my809vis1i-python3.12-pysdl3-0.9.8b1/lib/python3.12/site-packages/sdl3/bin/libSDL3_ttf.dylib, 0x0006): Library not loaded: /opt/homebrew/opt/harfbuzz/lib/libharfbuzz.0.dylib
  Referenced from: <0C7CE85E-DE89-38C3-BCE5-6F34F347BE98> /nix/store/vywskmfkwb412cm7r6ryq1my809vis1i-python3.12-pysdl3-0.9.8b1/lib/python3.12/site-packages/sdl3/bin/libSDL3_ttf.dylib
  Reason: tried: '/opt/homebrew/opt/harfbuzz/lib/libharfbuzz.0.dylib' (no such file), '/System/Volumes/Preboot/Cryptexes/OS/opt/homebrew/opt/harfbuzz/lib/libharfbuzz.0.dylib' (no such file), '/opt/homebrew/opt/harfbuzz/lib/libharfbuzz.0.dylib' (no such file)
```
