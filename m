From: "silvanshade" <silvanshade@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libblake3: use older tbb version on macOS
Date: Tue, 25 Mar 2025 17:29:53 +0000
Message-ID: <393048.c2752025257@nixpkgs.nixlore.dev>
In-Reply-To: <393048@nixpkgs.nixlore.dev>
References: <393048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393048#issuecomment-2752025257
X-GitHub-Login: silvanshade
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm okay with this change if it's necessary although if so maybe it would be better to just use the older version universally.

However, I'd like to understand why `tbb_2022` isn't working and maybe if there is an issue about it in the tbb repo or some other report about it somewhere.

We tested with this version upstream on macOS in the BLAKE3 repo on CI (since homebrew uses 2022) and it seemed to work fine there.
