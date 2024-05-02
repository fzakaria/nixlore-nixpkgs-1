From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] backblaze-b2: 3.18.0 -> 3.19.1
Date: Thu, 02 May 2024 01:58:02 +0000
Message-ID: <308370.r2034697632@nixpkgs.nixlore.dev>
In-Reply-To: <308370@nixpkgs.nixlore.dev>
References: <308370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308370#pullrequestreview-2034697632
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

The diff and the changelog looks fine to me.

- backblaze-b2
https://github.com/Backblaze/B2_Command_Line_Tool/compare/v3.18.0...v3.19.1
https://github.com/Backblaze/B2_Command_Line_Tool/blob/master/CHANGELOG.md
- b2sdk
https://github.com/Backblaze/b2-sdk-python/compare/v2.0.0...v2.1.0
https://github.com/Backblaze/b2-sdk-python/blob/master/CHANGELOG.md

I recommend adding diff and changelog to the commit message for ease of review.
I use `nix-update` for updates.

Reviewed-by: natsukium <natsukium@users.noreply.github.com>
