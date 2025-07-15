From: "alexandru0-dev" <alexandru0-dev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aerospace: 0.18.5-Beta -> 0.19.0-Beta
Date: Tue, 15 Jul 2025 05:01:14 +0000
Message-ID: <424582.c3071953328@nixpkgs.nixlore.dev>
In-Reply-To: <424582@nixpkgs.nixlore.dev>
References: <424582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424582#issuecomment-3071953328
X-GitHub-Login: alexandru0-dev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This release is supposed to fix one of the most annoying bugs in the 0.18.5 release, where all windows randomly get moved to the active screen, so it'd be great to see it in here (I updated my nix-darwin flake today assuming it would have been updated
>  it was release a whole four day ago after all! 😁).

Sorry, some time was lost as someone made a PR which also included the change of adding himself to maintainers of this package just so "he could receive notification of when it was updated in nixpkgs"
Also even if it was to be merged now, it takes some time to get into nixos-unstable channel for example

> Is anyone able to trigger the pending checks on the two macOS targets? 

Darwin CI is always crowded, as the rate of jobs getting queued is bigger than the rate of completion unfortunately, idk exactly who has those permissions tho

@axman6 you can still use nixpkgs-review to help review this PR and I would love it if you did
