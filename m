From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] aflplusplus: 4.10c -> 4.20c
Date: Fri, 14 Jun 2024 08:14:22 +0000
Message-ID: <305773.c2167497729@nixpkgs.nixlore.dev>
In-Reply-To: <305773@nixpkgs.nixlore.dev>
References: <305773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305773#issuecomment-2167497729
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That is indeed weird. If you don't find the cause for this failure we can disable the tests in the worse case, with a comment explaining this situation. If you want to continue debug this, I'd try to do so in a `nix develop` environment in a git checkout.
