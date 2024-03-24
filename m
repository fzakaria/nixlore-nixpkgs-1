From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/72] Minimal set of changes to get FreeBSD stdenv building again
Date: Sun, 24 Mar 2024 18:00:03 +0000
Message-ID: <296581.c2016887414@nixpkgs.nixlore.dev>
In-Reply-To: <296581@nixpkgs.nixlore.dev>
References: <296581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296581#issuecomment-2016887414
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The smaller they are, the easier they will be to review, and the more likely it will be that they can be merged quickly.  The main problem I see with the FreeBSD scope is that the changes are not explained at all.  Splitting it into more commits would make it easier to see which parts need explanation, but it could stay one big commit as well.

To manage expectations, though, I don't think we're going to get through this in a few days.  It's just too much code for that to be feasible if any amount of back and forth is required.
