From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mlton: 20210117 -> 20241230
Date: Tue, 20 May 2025 00:24:06 +0000
Message-ID: <408460.c2892566124@nixpkgs.nixlore.dev>
In-Reply-To: <408460@nixpkgs.nixlore.dev>
References: <408460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408460#issuecomment-2892566124
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I assume you don’t have a Apple device lying around to test? Can we just slap `broken` on the `meta` attribute for Darwin for this version? I would hate to see a lower-priority, minority platform be a blocker.

The general expectation is that `@NixOS/darwin-maintainers` should be pinged for Darwin‐specific issues and that it’s fine to mark non‐critical packages as broken on Darwin if there’s no timely response (see e.g. [RFC 0046](https://github.com/NixOS/rfcs/blob/d5a5aa7548fa424802d2fcd3b1b2a52d20d28324/rfcs/0046-platform-support-tiers.md#tier-2)). I don’t think this PR is urgent enough to break the package on Darwin on a single day’s notice, though of course if @booxter doesn’t figure it out soon (edit: looks like he already did) then marking it broken is a perfectly acceptable path to merge.
