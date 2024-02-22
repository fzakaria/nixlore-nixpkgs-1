From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-23.11] gitui: 0.24.3 -> 0.25.0
Date: Thu, 22 Feb 2024 04:03:35 +0000
Message-ID: <290447.c1958616609@nixpkgs.nixlore.dev>
In-Reply-To: <290447@nixpkgs.nixlore.dev>
References: <290447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290447#issuecomment-1958616609
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
       > error: package `clap_lex v0.7.0` cannot be built because it requires rustc 1.74 or newer, while the currently active rustc version is 1.73.0
       > Either upgrade to rustc 1.74 or newer, or use
       > cargo update -p clap_lex@0.7.0 --precise ver
       > where `ver` is the latest version of `clap_lex` supporting rustc 1.73.0
```
