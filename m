From: "motiejus" <motiejus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] compressDrv and compressDrvWeb follow up
Date: Wed, 07 Aug 2024 12:00:11 +0000
Message-ID: <332752.c2273302236@nixpkgs.nixlore.dev>
In-Reply-To: <332752@nixpkgs.nixlore.dev>
References: <332752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332752#issuecomment-2273302236
X-GitHub-Login: motiejus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I have read somewhere (can't find links handy) that for web server case, zstd may not be as useful as `brotli` due to longer decompression speed, but I may be wrong here.

I spent some time looking into this, it is [pure FUD](https://jakstys.lt/2024/web-compression/). I should know better than that before writing such statements. Sorry.

I will happily accept `zstd`.
