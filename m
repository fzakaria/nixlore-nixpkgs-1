From: "zachary-sunforge" <zachary-sunforge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport release-23.11] joshuto: 0.9.6 -> 0.9.8
Date: Sat, 30 Mar 2024 04:31:41 +0000
Message-ID: <297246.c2027911014@nixpkgs.nixlore.dev>
In-Reply-To: <297246@nixpkgs.nixlore.dev>
References: <297246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297246#issuecomment-2027911014
X-GitHub-Login: zachary-sunforge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am getting the same error as the x86_64-linux test shows when I try to update my system now.

```
       > error: package `clap_lex v0.7.0` cannot be built because it requires rustc 1.74 or newer, while the currently active rustc version is 1.73.0
       > Either upgrade to rustc 1.74 or newer, or use
       > cargo update -p clap_lex@0.7.0 --precise ver
       > where `ver` is the latest version of `clap_lex` supporting rustc 1.73.0
       For full logs, run 'nix log /nix/store/ymnzgsdc1wll20h98ni5lz06z83spf7d-joshuto-0.9.8.drv'.
```
