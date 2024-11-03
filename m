From: "orzklv" <orzklv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: stalwart-mail.webadmin
Date: Sun, 03 Nov 2024 15:14:23 +0000
Message-ID: <352874.c2453462492@nixpkgs.nixlore.dev>
In-Reply-To: <352874@nixpkgs.nixlore.dev>
References: <352874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/352874#issuecomment-2453462492
X-GitHub-Login: orzklv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@xanderio I'm very sorry for disturbing you, I'm still experiencing the issue. If you have some spare time, can you check my configuration please?
https://github.com/kolyma-labs/instances/blob/main/nixos/kolyma-1/services/mail.nix

 Error log
```
   Compiling webadmin v0.1.17 (/build/source)
WARNING: target 'wasm32-unknown-unknown' is not supported by 'cargo auditable'!
The build will continue, but no audit data will be injected into the binary.
    Finished `release` profile [optimized] target(s) in 1m 24s
2024-11-03T15:12:27.651358Z  INFO fetching cargo artifacts
2024-11-03T15:12:27.786998Z DEBUG processing WASM for webadmin
2024-11-03T15:12:27.845390Z ERROR  error
error from build pipeline

Caused by:
    0: error from asset pipeline
    1: couldn't find application wasm-bindgen
Error: error from build pipeline

Caused by:
    0: error from asset pipeline
    1: couldn't find application wasm-bindgen
```
