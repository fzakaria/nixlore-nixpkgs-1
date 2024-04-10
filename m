From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python312: 3.12.2 -> 3.12.3; python311: 3.11.8 -> 3.11.9
Date: Wed, 10 Apr 2024 14:54:50 +0000
Message-ID: <303057.c2047780047@nixpkgs.nixlore.dev>
In-Reply-To: <303057@nixpkgs.nixlore.dev>
References: <303057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303057#issuecomment-2047780047
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Tests for 3.11.9 fail on aarch64-darwin. I don't know if there is a problem with this bump yet. [#301257 (comment)](https://github.com/NixOS/nixpkgs/pull/301257#issuecomment-2042757531)

Looks like it's already broken in staging regardless of this change.
