From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] workflows/manual-nixos-v2: fix upload action
Date: Sun, 23 Mar 2025 12:26:57 +0000
Message-ID: <392360.c2746184269@nixpkgs.nixlore.dev>
In-Reply-To: <392360@nixpkgs.nixlore.dev>
References: <392360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392360#issuecomment-2746184269
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Okay @wolfgangwalther, it seems we _do_ need a matrix job. https://github.com/NixOS/nixpkgs/actions/runs/14018879798/job/39248127908?pr=392354#step:5:379
> 
> I couldn't catch it locally because I had binfmt setup.

Yes, commented the same in https://github.com/NixOS/nixpkgs/pull/391928/files#r2009100478. My test was borked because it pulled from cache, instead of building.
