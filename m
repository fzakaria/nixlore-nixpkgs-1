From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pyton312Packages.arelle: 18.3 -> 2.30.25, unbreak, refactor
Date: Wed, 06 Nov 2024 21:28:11 +0000
Message-ID: <337284.c2460819353@nixpkgs.nixlore.dev>
In-Reply-To: <337284@nixpkgs.nixlore.dev>
References: <337284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337284#issuecomment-2460819353
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@natsukium
Opened an issue about `_decimal`: https://github.com/NixOS/nixpkgs/issues/354088

Until that's fixed, I could just replace all occurrences of `from _decimal import` with `from decimal import`, which will just fall back to using the python implementation...
