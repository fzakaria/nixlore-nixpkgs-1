From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-23.11] cargo-deny: 0.14.11 -> 0.14.12
Date: Sat, 24 Feb 2024 15:27:24 +0000
Message-ID: <291071.c1962401316@nixpkgs.nixlore.dev>
In-Reply-To: <291071@nixpkgs.nixlore.dev>
References: <291071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291071#issuecomment-1962401316
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
       > error: package `clap_builder v4.5.1` cannot be built because it requires rustc 1.74 or newer, while the currently active rustc version is 1.73.0
       > Either upgrade to rustc 1.74 or newer, or use
       > cargo update -p clap_builder@4.5.1 --precise ver
       > where `ver` is the latest version of `clap_builder` supporting rustc 1.73.0
```
