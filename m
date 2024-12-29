From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] godini: init at 1.0.0, treegen: init at 1.1.0
Date: Sun, 29 Dec 2024 10:38:32 +0000
Message-ID: <368704.c2564682255@nixpkgs.nixlore.dev>
In-Reply-To: <368704@nixpkgs.nixlore.dev>
References: <368704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368704#issuecomment-2564682255
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `nixos-unstable` channel is its own branch. New changes like this always go into master (or staging, depending on the complexity) and will be merged into unstable, once Hydra CI passes.
See https://github.com/NixOS/nixpkgs/blob/9640018b2247891251565852d6218d57c135a495/CONTRIBUTING.md#flow-of-merged-pull-requests for more information on this process
