From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] xrootd: 5.5.5 -> 5.6.6, python311Packages.xrootd: init at 5.6.6
Date: Thu, 15 Feb 2024 14:54:43 +0000
Message-ID: <285505.c1946259591@nixpkgs.nixlore.dev>
In-Reply-To: <285505@nixpkgs.nixlore.dev>
References: <285505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285505#issuecomment-1946259591
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'll test locally/on LXPLUS these 2 days.

I tried PyXRootD today. It largely works with LD_LIBRARY_PATH set to `${xrootd.out}/lib`. However, I haven't got a way to write a Python-based `xrdcp` alternative for `passthru.tests`.
