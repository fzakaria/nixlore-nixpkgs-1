From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Improve Yarn support in Nixpkgs
Date: Fri, 07 Jun 2024 07:08:41 +0000
Message-ID: <317842.c2154227723@nixpkgs.nixlore.dev>
In-Reply-To: <317842@nixpkgs.nixlore.dev>
References: <317842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/317842#issuecomment-2154227723
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No, the key issue is that this is all volunteer work, while still expecting someone to spend dozens of hours a week maintaining JS tooling for infinite years to come. What I'm getting at is, filing this issue is acknowledging a problem - fine, that's what GH issues are for - but the way the description is phrased, it seems more like venting than a productive conversation. Unless you're willing to step up yourself, and are asking for help to get something going - then the conversation can go a different way.

It's not that unlike C imo; we have a similar lack of attention to the stdenv. Though we're fortunate to have had the stdenv and phases relatively well-defined from the past, now we have a single-digit-number of people who know what it does, and even less people to maintain it. It's similarly intimidating; few want to even try touching it. But if someone just says "stdenv sucks, pls fix" rather than stepping up, I hope you can see why that would leave a bad taste.
