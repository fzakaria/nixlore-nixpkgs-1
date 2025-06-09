From: "ipoupaille" <ipoupaille@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cnijfilter_2_80 cause local compilation of gcc13
Date: Mon, 09 Jun 2025 06:52:23 +0000
Message-ID: <414958.c2954849715@nixpkgs.nixlore.dev>
In-Reply-To: <414958@nixpkgs.nixlore.dev>
References: <414958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/414958#issuecomment-2954849715
X-GitHub-Login: ipoupaille
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

gcc13 is used because of https://github.com/NixOS/nixpkgs/commit/56bd205ea64b5aa0bd8052f3ddcce643e6d637a4
With my overlay, gcc13 is not used anymore, but gcc14 is used (from cache).
I added -std=gnu90, because without it it does not compile. Perhaps the raison that caused the use of gcc13.
