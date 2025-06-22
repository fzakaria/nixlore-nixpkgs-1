From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] workflows/labels: manage first-time contribution labels
Date: Sun, 22 Jun 2025 19:20:48 +0000
Message-ID: <417916.c2994389526@nixpkgs.nixlore.dev>
In-Reply-To: <417916@nixpkgs.nixlore.dev>
References: <417916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417916#issuecomment-2994389526
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think this broke my PR #419060 - because the upper-bound `to` calculation is `null` and it's checked _second_, if you make a change with 501+ rebuilds then the workflow fails.

Uh, thanks for the report. I guess we need to flip that and check for null first.
