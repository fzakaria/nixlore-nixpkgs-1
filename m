From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: rustc-wasm32
Date: Sat, 08 Jun 2024 21:49:40 +0000
Message-ID: <273142.c2156199134@nixpkgs.nixlore.dev>
In-Reply-To: <273142@nixpkgs.nixlore.dev>
References: <273142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/273142#issuecomment-2156199134
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`rustc-wasm32` is now just pointing to `rustc`, and that builds and exists in the binary cache:

```
pkgs/top-level/aliases.nix
1172:  rustc-wasm32 = rustc; # Added 2023-12-01
```
```
/nix/store/k39d1qjy8bz9l3q9jggwwppj090zs502-rustc-wrapper-1.77.2
```
