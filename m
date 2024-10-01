From: "momeemt" <momeemt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kcl: 0.9.8 -> 0.10.0
Date: Tue, 01 Oct 2024 05:06:48 +0000
Message-ID: <345613.c2384796815@nixpkgs.nixlore.dev>
In-Reply-To: <345613@nixpkgs.nixlore.dev>
References: <345613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345613#issuecomment-2384796815
X-GitHub-Login: momeemt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I received the following error when I built this package.

```
exporting https://github.com/kcl-lang/rust-protoc-bin-vendored (rev 53c1f87ffc3027642ea6b822025b1dc699a3135b) into /nix/store/vsf9ga9iy9y50dwg9c4yycd7qylxkmjd-rust-protoc-bin-vendored-53c1f87
Initialized empty Git repository in /nix/store/vsf9ga9iy9y50dwg9c4yycd7qylxkmjd-rust-protoc-bin-vendored-53c1f87/.git/
fatal: unable to access 'https://github.com/kcl-lang/rust-protoc-bin-vendored/': OpenSSL/3.0.14: error:16000069:STORE routines::unregistered scheme
fatal: unable to access 'https://github.com/kcl-lang/rust-protoc-bin-vendored/': OpenSSL/3.0.14: error:16000069:STORE routines::unregistered scheme
fatal: unable to access 'https://github.com/kcl-lang/rust-protoc-bin-vendored/': OpenSSL/3.0.14: error:16000069:STORE routines::unregistered scheme
Unable to checkout 53c1f87ffc3027642ea6b822025b1dc699a3135b from https://github.com/kcl-lang/rust-protoc-bin-vendored.
```
