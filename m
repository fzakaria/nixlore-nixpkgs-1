From: "fabianhjr" <fabianhjr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nix: 2.18 -> 2.24
Date: Tue, 17 Sep 2024 21:11:13 +0000
Message-ID: <335342.r2311077549@nixpkgs.nixlore.dev>
In-Reply-To: <335342@nixpkgs.nixlore.dev>
References: <335342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335342#pullrequestreview-2311077549
X-GitHub-Login: fabianhjr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Ran:
- `nix build .#nixosTests.misc`

Thanks for adding some new testing. Seems like all major points have been addressed and further improvements can be done in future merge requests.

Failing test is also failing on the main branch with very similar log: https://hydra.nixos.org/build/272709812/nixlog/1

Tested switching locally

Reviewed-by: fabianhjr <fabianhjr@users.noreply.github.com>
