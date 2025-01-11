From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [BACKPORT]bilibili: 1.15.2-2 -> 1.16.1-3
Date: Sat, 11 Jan 2025 16:46:45 +0000
Message-ID: <372922.c2585330831@nixpkgs.nixlore.dev>
In-Reply-To: <372922@nixpkgs.nixlore.dev>
References: <372922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372922#issuecomment-2585330831
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This seems to involve 3 PRs - please cherry-pick as separate commits and with `-x`. This will allow the cherry-pick CI job to confirm the contents. Too much patch for me to check manually.

Alternatively, remove and add the label again in the first of those PRs with the bulk of changes. This should be possible to backport without conflict now, I guess.
