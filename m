From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ruff: skip some failing tests on darwin
Date: Sun, 19 Jan 2025 03:00:28 +0000
Message-ID: <374697.c2600531586@nixpkgs.nixlore.dev>
In-Reply-To: <374697@nixpkgs.nixlore.dev>
References: <374697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374697#issuecomment-2600531586
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I changed to using `cargoTestFlags` instead of `checkFlags`.
Also, `cargoCheckHook` was called twice, so it was removed.
