From: "henrirosten" <henrirosten@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] sbomnix: 1.4.5 -> 1.6.1
Date: Thu, 28 Mar 2024 13:24:48 +0000
Message-ID: <299429.c2025181613@nixpkgs.nixlore.dev>
In-Reply-To: <299429@nixpkgs.nixlore.dev>
References: <299429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299429#issuecomment-2025181613
X-GitHub-Login: henrirosten
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@06kellyjac: 
> _For existing PRs it can be good to use fetchpatch with the github .patch path for the commit._

If we do that, and the vulnix PR https://github.com/nix-community/vulnix/pull/80 is later closed or maybe force-pushed to a new version, does the fetchpatch still work with old patch URLs? I was unsure, so thought it might be better to include the patch files in this PR.

> _For getting merges done in nix-community asking in the nix matrix might help_

Tried to get some attention in that channel too. I see others have requested merging that PR too, see the comments in: https://github.com/nix-community/vulnix/pull/80

> _In some cases downgrades won't be accepted and the package will need to be updated to newer dependencies_

Okay, the reason for downgrades in this case are explained in the comments on the changes in this PR. Let me know if we should do something else in this case instead.
