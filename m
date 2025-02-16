From: "definfo" <definfo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] miniserve 0.28.0 -> 0.29.0
Date: Sun, 16 Feb 2025 10:40:20 +0000
Message-ID: <382085.c2661370292@nixpkgs.nixlore.dev>
In-Reply-To: <382085@nixpkgs.nixlore.dev>
References: <382085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382085#issuecomment-2661370292
X-GitHub-Login: definfo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Confirmed that cargoHash does not match. Seem that cargoHash is checked before src using an old hash, then the vendor fetcher will somehow produce an incorrect vendor hash output :thinking:
