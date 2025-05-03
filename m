From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] LPCNet: drop
Date: Sat, 03 May 2025 19:32:20 +0000
Message-ID: <403914.r2813292931@nixpkgs.nixlore.dev>
In-Reply-To: <403914@nixpkgs.nixlore.dev>
References: <403914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403914#pullrequestreview-2813292931
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

This is so weird - @illdefined has contributed `lpcnetfreedv` in #142368 and I'm surprised they missed that LPCNet was already available in Nixpkgs since #316920 ...

I have several comments on the `lpcnetfreedv` expression, and I think that _it_ should be removed and LPCNet should be kept and potentially could be updated to `0.5-unstable-2025-01-19`.
