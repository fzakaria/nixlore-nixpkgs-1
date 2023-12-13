From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zoxide: 0.9.2 -> unstable-2023-11-20
Date: Wed, 13 Dec 2023 16:32:21 +0000
Message-ID: <273882.r1780047348@nixpkgs.nixlore.dev>
In-Reply-To: <273882@nixpkgs.nixlore.dev>
References: <273882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273882#pullrequestreview-1780047348
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Upstream diff LGTM https://github.com/ajeetdsouza/zoxide/compare/v0.9.2...3022cf3686b85288e6fbecb2bd23ad113fd83f3b

Its README calls out that they won't support anything less than Nushell 0.86.0, but the `23.11-beta` tag has 0.87.0, so this is good, and also should probably be backported to 23.11 to fix this there as well.

Reviewed-by: cole-h <cole-h@users.noreply.github.com>
