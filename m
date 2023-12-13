From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-23.11] zoxide: 0.9.2 -> unstable-2023-11-20
Date: Wed, 13 Dec 2023 16:36:21 +0000
Message-ID: <274010.c1854283038@nixpkgs.nixlore.dev>
In-Reply-To: <274010@nixpkgs.nixlore.dev>
References: <274010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274010#issuecomment-1854283038
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I deem this backport acceptable because it fixes compatibility with Nushell 0.86+, and Nushell 0.87 was the version in the `23.11-beta` tag (i.e. everybody who uses zoxide + nushell in 23.11 is broken right now).
