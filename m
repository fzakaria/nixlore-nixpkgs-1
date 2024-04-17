From: "NorfairKing" <NorfairKing@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] icu: Make static linking possible
Date: Wed, 17 Apr 2024 21:28:46 +0000
Message-ID: <304772.c2062420883@nixpkgs.nixlore.dev>
In-Reply-To: <304772@nixpkgs.nixlore.dev>
References: <304772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304772#issuecomment-2062420883
X-GitHub-Login: NorfairKing
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> what is the advantage of this flag in comparison to pkgsStatic.icu ? (which already builds it seems)

I'd like to be able to statically link outside of `pkgsStatic` and "just" using `dontDisableStatic = true` doesn't cut it for `icu`.
