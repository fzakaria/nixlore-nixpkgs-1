From: "0xTheFr34k" <0xTheFr34k@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: netexec
Date: Wed, 19 Feb 2025 13:50:11 +0000
Message-ID: <383232.c2668715167@nixpkgs.nixlore.dev>
In-Reply-To: <383232@nixpkgs.nixlore.dev>
References: <383232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/383232#issuecomment-2668715167
X-GitHub-Login: 0xTheFr34k
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This is not actually a build failure of `netexec`, but of `python312Packages.asn1tools`. It has already been fixed in [ec6a3fd](https://github.com/NixOS/nixpkgs/commit/ec6a3fdebbea68f250ee716d363f87c0f3dde575), but your home-manager is probably still using a revision of nixpkgs where it wasn't fixed yet.

how can i force my hm to use the fixed revision
