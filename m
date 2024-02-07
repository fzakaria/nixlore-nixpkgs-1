From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos: drop scripted initrd networking
Date: Wed, 07 Feb 2024 23:01:57 +0000
Message-ID: <287043.c1933076873@nixpkgs.nixlore.dev>
In-Reply-To: <287043@nixpkgs.nixlore.dev>
References: <287043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287043#issuecomment-1933076873
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As you can read:

> Transform this PR into a warning-only PRs and prepare the drop PR for 24.05 branch-off for a full release cycle of deprecation: I don't suggest it because there's no maintainer and this just cause maintenance churn on the systemd stage 1 side.

There's even a proper Discourse discussion on the way to go for the deprecation and even a discussion on Matrix on how to do such deprecations, this PR is marked on draft to signal clearly I'm not proceeding with it, at the time.

But I'm not planning to write the warning / deprecation PRs.
