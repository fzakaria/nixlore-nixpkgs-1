From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/matrix-synapse: Add UNIX domain socket listener support
Date: Mon, 05 Feb 2024 13:43:39 +0000
Message-ID: <286172.c1927043341@nixpkgs.nixlore.dev>
In-Reply-To: <286172@nixpkgs.nixlore.dev>
References: <286172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286172#issuecomment-1927043341
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> We could also replace the filtering of finalSettings in line 10

I came up with a recursive variant, that should work. It could also be generalized and reused elsewhere.
