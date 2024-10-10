From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.plotly: disable checks on darwin, unbreak
Date: Thu, 10 Oct 2024 00:53:03 +0000
Message-ID: <347567.r2358611466@nixpkgs.nixlore.dev>
In-Reply-To: <347567@nixpkgs.nixlore.dev>
References: <347567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347567#pullrequestreview-2358611466
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I made it all work properly on Darwin without breaking Linux. The review tool wouldn't let me put `optional-dependencies` in the right place beneath `dependencies`, so please do so.

If we're rebuilding a slew of Darwin packages, might as well do it right.
