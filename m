From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-23.11] clipcat: 0.16.4 -> 0.16.5
Date: Sat, 06 Apr 2024 15:41:00 +0000
Message-ID: <302105.c2041121355@nixpkgs.nixlore.dev>
In-Reply-To: <302105@nixpkgs.nixlore.dev>
References: <302105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302105#issuecomment-2041121355
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
       > error: package `zvariant v4.0.2` cannot be built because it requires rustc 1.75 or newer, while the currently active rustc version is 1.73.0
       > Either upgrade to rustc 1.75 or newer, or use
       > cargo update -p zvariant@4.0.2 --precise ver
       > where `ver` is the latest version of `zvariant` supporting rustc 1.73.0
```
