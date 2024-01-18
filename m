From: "Misterio77" <Misterio77@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] en-croissant: init at 0.9.2
Date: Thu, 18 Jan 2024 13:54:49 +0000
Message-ID: <271493.c1898525197@nixpkgs.nixlore.dev>
In-Reply-To: <271493@nixpkgs.nixlore.dev>
References: <271493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271493#issuecomment-1898525197
X-GitHub-Login: Misterio77
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey @lcscosta,

Getting hash mismatches in my aarch64 machine:
```
error: hash mismatch in fixed-output derivation '/nix/store/pnlis9cxbi5a0wbmybzrhf63r9cz9ism-en-croissant-pnpm-deps-0.8.0.drv':
         specified: sha256-VfX5333MYqjCI2+8cTlr6313TojDFSYlytYb0Us2olA=
            got:    sha256-H8oWgAo8TRkgNnmAAsV9923BbLiUbOAJoW7x/Vzml20=
```

nix-info:
 - system: `"aarch64-linux"`
 - host os: `Linux 6.1.67, NixOS, 24.05 (Uakari), 24.05.20240108.317484b`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
