From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zelda64recomp: init at 1.2.2
Date: Sun, 18 Aug 2024 19:30:04 +0000
Message-ID: <313013.c2295365557@nixpkgs.nixlore.dev>
In-Reply-To: <313013@nixpkgs.nixlore.dev>
References: <313013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313013#issuecomment-2295365557
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 313013` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- zelda64recomp

  2 packages built:

- n64recomp
- z64decompress
```log
┏━ 1 Errors: 
┃ error: builder for '/nix/store/dw4ad54gxk2v1c48cpymgjzdqyj3dbdc-mm.us.rev1.rom.z64.drv' failed with exit code 1;
┃        last 12 log lines:
┃        >
┃        > ***
┃        > zelda64recomp currently only supports the US version of Majora's Mask.
┃        >
┃        > Please rename your copy to mm.us.rev1.rom.z64 and add it to the nix store using
┃        >
┃        > nix-store --add-fixed sha256 mm.us.rev1.rom.z64
┃        >
┃        > and rebuild.
┃        >
┃        > ***
┃        >
┃        For full logs, run 'nix log /nix/store/dw4ad54gxk2v1c48cpymgjzdqyj3dbdc-mm.us.rev1.rom.z64.drv'.
```
as expected
