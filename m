From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] julia_110{,-bin}: 1.10.4 -> 1.10.8
Date: Wed, 04 Dec 2024 00:01:11 +0000
Message-ID: <361201.c2515830989@nixpkgs.nixlore.dev>
In-Reply-To: <361201@nixpkgs.nixlore.dev>
References: <361201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361201#issuecomment-2515830989
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hmm, but you might have built LLVM yourself rather than getting it from cache.

Nah, these are freshly fetched from the cache.

> Does your `Sys.CPU_NAME` show the same results? Your system can't be both `znver3` and `znver4`...

Same, I guess it's just the older llvm versions don't recognize znver4 yet thus falling back to znver3.
