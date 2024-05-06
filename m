From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-23.11] cargo-duplicates: 0.5.1 -> 0.6.0
Date: Mon, 06 May 2024 17:02:36 +0000
Message-ID: <309574.c2096509087@nixpkgs.nixlore.dev>
In-Reply-To: <309574@nixpkgs.nixlore.dev>
References: <309574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309574#issuecomment-2096509087
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
       > error: package `clap v4.5.4` cannot be built because it requires rustc 1.74 or newer, while the currently active rustc version is 1.73.0
       > Either upgrade to rustc 1.74 or newer, or use
       > cargo update -p clap@4.5.4 --precise ver
       > where `ver` is the latest version of `clap` supporting rustc 1.73.0
```
