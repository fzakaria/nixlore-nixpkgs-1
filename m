From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] libreoffice-still: 7.5.9.2 -> 7.6.5.2, libreoffice-fresh: 7.6.4.1 -> 24.2.0.3, libreoffice-bin: 7.6.4 -> 7.6.5
Date: Thu, 29 Feb 2024 05:54:09 +0000
Message-ID: <292204.c1970458656@nixpkgs.nixlore.dev>
In-Reply-To: <292204@nixpkgs.nixlore.dev>
References: <292204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292204#issuecomment-1970458656
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Strictly speaking `zlib` being in `buildInputs` is more about `ld` not complaining about failing to find `libz`, here I guess `-lz` is not passed where it should be? Almost tempted to just enfoce `-lz` via `NIX_LDFLAGS`…
