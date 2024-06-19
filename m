From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jetbrains: build from source code with jbr-no-jcef-17
Date: Wed, 19 Jun 2024 07:37:37 +0000
Message-ID: <320808.r2127338855@nixpkgs.nixlore.dev>
In-Reply-To: <320808@nixpkgs.nixlore.dev>
References: <320808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320808#pullrequestreview-2127338855
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

A bit icky to have so much duplication between `17.nix` and `default.nix`, but I can see how removing the duplication would make things more complex, so the trade-off seems fair.

Can confirm `jetbrains.idea-community` now starts again and opens nontrivial projects fine.

Fixes #320782

Reviewed-by: raboof <raboof@users.noreply.github.com>
