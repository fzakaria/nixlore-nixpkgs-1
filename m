From: "haruki7049" <haruki7049@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: zig
Date: Thu, 14 Nov 2024 12:33:15 +0000
Message-ID: <353702.c2476241173@nixpkgs.nixlore.dev>
In-Reply-To: <353702@nixpkgs.nixlore.dev>
References: <353702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/353702#issuecomment-2476241173
X-GitHub-Login: haruki7049
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey @cpick, Did you try `nix build github:NixOS/nixpkgs/774183fcfe0583c03008b54995c5c2a1467ea762#zig`?

I tried this command, then this command successed.

```txt
 - system: `"aarch64-darwin"`
 - host os: `Darwin 24.1.0, macOS 15.1`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.18.2`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/store/63lvc59rjz075kb1f11xww2x2xqpw1pn-source`
```

If you successed to run the command, the cause might be happened by Hydra.
