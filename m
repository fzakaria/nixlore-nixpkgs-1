From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libwpe: 1.14.1 -> 1.14.2
Date: Sat, 27 Jan 2024 19:52:21 +0000
Message-ID: <283929.r1847218701@nixpkgs.nixlore.dev>
In-Reply-To: <283929@nixpkgs.nixlore.dev>
References: <283929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283929#pullrequestreview-1847218701
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Changing to staging to avoid webkitgtk rebuild. I would hope https://github.com/WebPlatformForEmbedded/libwpe/commit/f4628551b02285a58a9fbec41c0e22c964b22469 does not affect us and https://github.com/WebPlatformForEmbedded/libwpe/commit/e346a31309559664c4cb0df299fb7ce17377c2e2 relaxes API constraints.

Reviewed-by: jtojnar <jtojnar@users.noreply.github.com>
