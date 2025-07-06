From: "lzcunt" <lzcunt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] mlibc: init at 7.0.0
Date: Sun, 06 Jul 2025 11:51:10 +0000
Message-ID: <371092.c3041368526@nixpkgs.nixlore.dev>
In-Reply-To: <371092@nixpkgs.nixlore.dev>
References: <371092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371092#issuecomment-3041368526
X-GitHub-Login: lzcunt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like this didn't cause a mass rebuild (which I didn't expect)

Shouldn't changing configure flags of gcc-nolibc and autoreconf'ing cause a mass rebuild?
