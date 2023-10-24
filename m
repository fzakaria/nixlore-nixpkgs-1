From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "nixos/sway: add enableRealtime option"
Date: Tue, 24 Oct 2023 18:51:47 +0000
Message-ID: <263206.r1695661378@nixpkgs.nixlore.dev>
In-Reply-To: <263206@nixpkgs.nixlore.dev>
References: <263206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263206#pullrequestreview-1695661378
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I am in favor of:
- Removing the `default = true` from `enableRealtime` option
- Dropping the patch because it seems useless for now: https://github.com/NixOS/nixpkgs/pull/259066#issuecomment-1771212354

However I still think we should keep this option. So -1 for the way this PR is right now.
