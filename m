From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rstudio: build as electron app, add darwin support
Date: Fri, 21 Feb 2025 12:41:04 +0000
Message-ID: <362637.c2674454223@nixpkgs.nixlore.dev>
In-Reply-To: <362637@nixpkgs.nixlore.dev>
References: <362637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362637#issuecomment-2674454223
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> i just saw that BLAS is from the system, and not nix blas.

Is that not just R's issue? Can you run `sessionInfo()` on the R repl?
