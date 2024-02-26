From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-23.11] probe-rs: 0.22.0 -> 0.23.0
Date: Mon, 26 Feb 2024 14:56:05 +0000
Message-ID: <291580.c1964341069@nixpkgs.nixlore.dev>
In-Reply-To: <291580@nixpkgs.nixlore.dev>
References: <291580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291580#issuecomment-1964341069
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
       > error: package `clap_derive v4.5.0` cannot be built because it requires rustc 1.74 or newer, while the currently active rustc version is 1.73.0
       > Either upgrade to rustc 1.74 or newer, or use
       > cargo update -p clap_derive@4.5.0 --precise ver
       > where `ver` is the latest version of `clap_derive` supporting rustc 1.73.0
```
