From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] glasgow: 0-unstable-2025-01-26 -> 0-unstable-2025-07-28
Date: Mon, 28 Jul 2025 18:53:17 +0000
Message-ID: <382355.c3128556006@nixpkgs.nixlore.dev>
In-Reply-To: <382355@nixpkgs.nixlore.dev>
References: <382355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382355#issuecomment-3128556006
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/GlasgowEmbedded/glasgow/issues/982 got fixed, this PR has been updated and history restructured a bit.

This now:

 - bumps the version to the latest glasgow HEAD
 - building the same firmware as upstream, bit-by-bit (and verifies it)
 - updates the package expression a bit more to use current python package style
 - documents why we cannot use `pytestCheckHook`
 - Reduces the amount of chores with `pdmVersion`
 - Removes the update script, as we cannot update automatically (firmware commit ID is needed)
