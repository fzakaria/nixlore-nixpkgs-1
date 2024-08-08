From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python31{1,2}Packages.subliminal: 2.1.0 -> 2.2.1, python31{1,2}Packages.enzyme: 0.4.1 -> 0.5.2, python31{1,2}Packages.pysubs2: 1.6.1 -> 1.7.3
Date: Thu, 08 Aug 2024 04:07:18 +0000
Message-ID: <333098.r2226816140@nixpkgs.nixlore.dev>
In-Reply-To: <333098@nixpkgs.nixlore.dev>
References: <333098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333098#pullrequestreview-2226816140
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Hello and thanks for the PR!

2 general and important comments:

1. Every PR should start with the prefix `python31{1,2}Packages.<pkg>`, similarly to the PR title - this way ofborg will guess automatically what attributes to build.
2. Please add a separate commit for the `nixfmt`ing of each file - unfortunately, `nixfmt` adds a lot of diff noise, and that makes it a bit more difficult to review.
