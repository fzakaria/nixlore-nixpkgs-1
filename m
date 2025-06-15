From: "auipga" <auipga@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vectorcode: fails to start bundled chromadb
Date: Sun, 15 Jun 2025 12:29:50 +0000
Message-ID: <415770.c2973763964@nixpkgs.nixlore.dev>
In-Reply-To: <415770@nixpkgs.nixlore.dev>
References: <415770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/415770#issuecomment-2973763964
X-GitHub-Login: auipga
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```sh
journalctl -u chromadb

Jun 15 14:08:55 laptop chroma[42094]: error: unexpected argument '--log-path' found
Jun 15 14:08:55 laptop chroma[42094]:   tip: to pass '--log-path' as a value, use '-- --log-path'
Jun 15 14:08:55 laptop chroma[42094]: Usage: chroma run <CONFIG_PATH|--path <PATH>|--host <HOST>|--port <PORT>>
Jun 15 14:08:55 laptop chroma[42094]: For more information, try '--help'.
```
https://github.com/NixOS/nixpkgs/blob/56b033fe4f9da755b1872466f24b32df7cfc229e/nixos/modules/services/databases/chromadb.nix#L84
