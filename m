From: "aMOPel" <aMOPel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] opendeck: init at 2.2.1
Date: Thu, 19 Feb 2026 16:44:47 +0000
Message-ID: <358223.c3928454804@nixpkgs.nixlore.dev>
In-Reply-To: <358223@nixpkgs.nixlore.dev>
References: <358223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358223#issuecomment-3928454804
X-GitHub-Login: aMOPel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Unfortunately Deno's native caching abilities are very brittle and shouldn't be relied upon and we still need a better alternative, which is why this PR still cannot be merged at this moment. See https://github.com/NixOS/nixpkgs/pull/417591, https://github.com/NixOS/nixpkgs/pull/407434#issuecomment-2979133509.

I made a separate repo for the buildDenoPackage now, since I don't expect the new PR to ever get merged into nixpkgs due to nobody reviewing my code.

https://github.com/aMOPel/deno2nix
