From: "b-rodrigues" <b-rodrigues@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] quarto: 1.3.450 -> 1.4.550
Date: Thu, 25 Jan 2024 13:03:13 +0000
Message-ID: <263108.c1910182132@nixpkgs.nixlore.dev>
In-Reply-To: <263108@nixpkgs.nixlore.dev>
References: <263108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263108#issuecomment-1910182132
X-GitHub-Login: b-rodrigues
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Everything seems to be working well with the 1.4 release, also added support for typst, thanks @camillemndn for nudging me! Just running `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"` and if everything’s ok I’ll squash the commits and change the status from this PR from draft.
