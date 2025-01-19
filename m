From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] netbird: 0.35.2 -> 0.36.3
Date: Sun, 19 Jan 2025 11:24:22 +0000
Message-ID: <375002.r2560980471@nixpkgs.nixlore.dev>
In-Reply-To: <375002@nixpkgs.nixlore.dev>
References: <375002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375002#pullrequestreview-2560980471
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Hola, thank you for your PR. :)

Unfortunately, there are a few things wrong:
- you should only do 1 commit and only for the actual update
- changes that are not relevant to the update should be made in another PR
- There is actually [already a PR](https://github.com/NixOS/nixpkgs/pull/374454#event-15971485014) to update NetBird (although it doesn't contain the latest changes)

But I may be wrong, what's your stance @Saturn745?
