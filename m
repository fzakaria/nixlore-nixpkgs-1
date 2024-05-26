From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] v8: 9.7.106.18 -> 12.5.227.9
Date: Sun, 26 May 2024 23:02:33 +0000
Message-ID: <314404.c2132424282@nixpkgs.nixlore.dev>
In-Reply-To: <314404@nixpkgs.nixlore.dev>
References: <314404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314404#issuecomment-2132424282
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This gets us a bit further until we get `error: no member named 'aligned_alloc' in the global namespace`.. which I'm struggling with because I expected the `FORCE_MAC_SDK_MIN` setting to address that.

`aligned_alloc` requires at least the 10.15 SDK.
