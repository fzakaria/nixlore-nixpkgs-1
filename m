From: "TheAwesome98-Real" <TheAwesome98-Real@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dolphin-emu: set correct git revision
Date: Sun, 18 May 2025 13:31:14 +0000
Message-ID: <408194.c2888992295@nixpkgs.nixlore.dev>
In-Reply-To: <408194@nixpkgs.nixlore.dev>
References: <408194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408194#issuecomment-2888992295
X-GitHub-Login: TheAwesome98-Real
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

if you don't have flakes on, you need to run it like this:
```console
[lily@dawn:~]$ nix --extra-experimental-features nix-command --extra-experimental-features flakes run github:nixos/nixpkgs/refs/pull/408194/merge#dolphin-emu
```
