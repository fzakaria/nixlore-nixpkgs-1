From: "0xB10C" <0xB10C@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bitcoind: 28.1 -> 29.0
Date: Tue, 15 Apr 2025 16:43:57 +0000
Message-ID: <398586.c2806819618@nixpkgs.nixlore.dev>
In-Reply-To: <398586@nixpkgs.nixlore.dev>
References: <398586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398586#issuecomment-2806819618
X-GitHub-Login: 0xB10C
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ZMQ and legacy wallet support (Berkeley DB) seems to be missing. Could possibly add -DWITH_USDT=ON too as it's included in upstream release builds, but not as important I think.

doing this in https://github.com/NixOS/nixpkgs/pull/398911
