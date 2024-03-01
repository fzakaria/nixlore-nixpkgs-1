From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport release-23.11]: cargo-deny: 0.14.11 -> 0.14.14
Date: Fri, 01 Mar 2024 15:28:06 +0000
Message-ID: <292569.c1973387837@nixpkgs.nixlore.dev>
In-Reply-To: <292569@nixpkgs.nixlore.dev>
References: <292569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292569#issuecomment-1973387837
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
       > error: package `clap v4.5.1` cannot be built because it requires rustc 1.74 or newer, while the currently active rustc version is 1.73.0
       > Either upgrade to rustc 1.74 or newer, or use
       > cargo update -p clap@4.5.1 --precise ver
       > where `ver` is the latest version of `clap` supporting rustc 1.73.0
```

once again.
