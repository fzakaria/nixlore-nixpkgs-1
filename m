From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] xrootd: 5.5.5 -> 5.6.6, python311Packages.xrootd: init at 5.6.6
Date: Fri, 02 Feb 2024 10:54:02 +0000
Message-ID: <285505.c1923560123@nixpkgs.nixlore.dev>
In-Reply-To: <285505@nixpkgs.nixlore.dev>
References: <285505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285505#issuecomment-1923560123
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I tried to package xrootd-python before, but didn't make it build.

I was able to make it build.
However I am kindof blocked by this "cycle" issue on the main `xrootd` package...
