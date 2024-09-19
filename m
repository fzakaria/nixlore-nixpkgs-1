From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nix: revert default to 2.18 for now
Date: Thu, 19 Sep 2024 14:11:03 +0000
Message-ID: <343032.c2361099186@nixpkgs.nixlore.dev>
In-Reply-To: <343032@nixpkgs.nixlore.dev>
References: <343032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343032#issuecomment-2361099186
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think we arrived at the consensus to merge the bump as long as we’re willing to revert if problems crop up again, given the reaction to https://github.com/NixOS/nixpkgs/pull/335342#pullrequestreview-2302978504 and discussion with @fabianhjr on Matrix when they were making the decision to merge. If there are channel‐blocking eval crash issues cropping up even on the small channel I don’t think we should let a delay risk this shipping to the channels before further assessment.
