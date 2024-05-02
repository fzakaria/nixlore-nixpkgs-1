From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] [Backport release 23.11]: mdbook-pagetoc: 0.1.7 -> 0.2.0
Date: Thu, 02 May 2024 13:19:55 +0000
Message-ID: <308310.c2090484358@nixpkgs.nixlore.dev>
In-Reply-To: <308310@nixpkgs.nixlore.dev>
References: <308310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308310#issuecomment-2090484358
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
       > error: package `clap_builder v4.5.2` cannot be built because it requires rustc 1.74 or newer, while the currently active rustc version is 1.73.0
       > Either upgrade to rustc 1.74 or newer, or use
       > cargo update -p clap_builder@4.5.2 --precise ver
       > where `ver` is the latest version of `clap_builder` supporting rustc 1.73.0
```
