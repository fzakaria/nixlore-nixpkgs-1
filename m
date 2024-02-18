From: "nrdxp" <nrdxp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/github-runners: allow removing nix from PATH
Date: Sun, 18 Feb 2024 19:37:37 +0000
Message-ID: <289607.c1951424925@nixpkgs.nixlore.dev>
In-Reply-To: <289607@nixpkgs.nixlore.dev>
References: <289607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289607#issuecomment-1951424925
X-GitHub-Login: nrdxp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In any case, I feel it's a bit presumptuous to assume that users want Nix on the runner. But you make a good point. Even so I can add a commit to simply remove access to the daemon socket if this boolean is false.
