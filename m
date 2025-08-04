From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: Pangolin stack
Date: Mon, 04 Aug 2025 23:53:13 +0000
Message-ID: <400124.c3152827649@nixpkgs.nixlore.dev>
In-Reply-To: <400124@nixpkgs.nixlore.dev>
References: <400124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/400124#issuecomment-3152827649
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Plenty of updates, in fact. @jackrosenberg has been extremely hard at work for the past four months to get the Pangolin modules merged.

Currently, using them requires you to get different branches from jack's fork and my fork and combine them in a merge commit that you can point your configuration to. We're waiting for the 1.8.0 update in #419533 to get merged, in order to unblock the main Pangolin module in #416148 and further improvements like the Olm module and documentation in #428592.

If you would like to help, please review any of these PRs.
