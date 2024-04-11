From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-23.11] mcumgr-client: init at 0.0.4
Date: Thu, 11 Apr 2024 00:27:26 +0000
Message-ID: <302983.c2048643682@nixpkgs.nixlore.dev>
In-Reply-To: <302983@nixpkgs.nixlore.dev>
References: <302983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302983#issuecomment-2048643682
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
       > error: package `clap_derive v4.5.4` cannot be built because it requires rustc 1.74 or newer, while the currently active rustc version is 1.73.0
       > Either upgrade to rustc 1.74 or newer, or use
       > cargo update -p clap_derive@4.5.4 --precise ver
       > where `ver` is the latest version of `clap_derive` supporting rustc 1.73.0
```
