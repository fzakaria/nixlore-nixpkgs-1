From: "abread" <abread@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python31{1,2}Packages.subliminal: 2.1.0 -> 2.2.1, python31{1,2}Packages.enzyme: 0.4.1 -> 0.5.2, python31{1,2}Packages.pysubs2: 1.6.1 -> 1.7.3
Date: Thu, 08 Aug 2024 07:57:06 +0000
Message-ID: <333098.c2275188336@nixpkgs.nixlore.dev>
In-Reply-To: <333098@nixpkgs.nixlore.dev>
References: <333098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333098#issuecomment-2275188336
X-GitHub-Login: abread
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I addressed all comments (fixed the specific ones, separated out `nixfmt` executions into separate commits, changed the PR title).

That said, I think there may have been a miscommunication here:
> Every PR should start with the prefix python31{1,2}Packages.<pkg>, similarly to the PR title - this way ofborg will guess automatically what attributes to build.

Did you mean "Every commit message" or is it really just the PR title?  @doronbehar
