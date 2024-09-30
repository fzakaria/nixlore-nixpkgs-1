From: "iFreilicht" <iFreilicht@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-24.05] nvd: switch source repository to Sourcehut
Date: Mon, 30 Sep 2024 09:34:28 +0000
Message-ID: <345406.r2336908828@nixpkgs.nixlore.dev>
In-Reply-To: <345406@nixpkgs.nixlore.dev>
References: <345406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345406#pullrequestreview-2336908828
X-GitHub-Login: iFreilicht
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Tested on aarch64_darwin with `nix-shell -p nixpkgs-review --run "nixpkgs-review pr 345406"`. Everything works just like before, I tested both the list and diff features.

The commit on sourcehut is exactly the same as the one one gitlab, as the unchanged `src.hash` indicates.

Reviewed-by: iFreilicht <iFreilicht@users.noreply.github.com>
