From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] p7zip: 17.05 -> 17.06
Date: Wed, 08 Jan 2025 12:46:11 +0000
Message-ID: <372044.c2577589702@nixpkgs.nixlore.dev>
In-Reply-To: <372044@nixpkgs.nixlore.dev>
References: <372044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372044#issuecomment-2577589702
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Fix CVE-2021-3520 affected components Lz4 1.9.3 in p7zip17 (#239)

https://github.com/zeshuai007/p7zip/tree/bc9f4a254461436ef02d175fc2c6a5f04555de1a/C/lz4

Might be worth checking if the vendored `lz4` code is used and if we can replace it with `lz4` in nixpkgs
