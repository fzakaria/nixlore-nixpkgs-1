From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-23.11] cargo-generate: 0.19.0 -> 0.20.0
Date: Thu, 28 Mar 2024 14:16:20 +0000
Message-ID: <299513.c2025292764@nixpkgs.nixlore.dev>
In-Reply-To: <299513@nixpkgs.nixlore.dev>
References: <299513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299513#issuecomment-2025292764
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
