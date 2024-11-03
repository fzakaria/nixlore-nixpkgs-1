From: "mikatammi" <mikatammi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.torch: switch to apple-sdk_13
Date: Sun, 03 Nov 2024 14:03:55 +0000
Message-ID: <351778.c2453439361@nixpkgs.nixlore.dev>
In-Reply-To: <351778@nixpkgs.nixlore.dev>
References: <351778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351778#issuecomment-2453439361
X-GitHub-Login: mikatammi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > > Strangely I noticed tests started failing in accelerate-package, which depends on torch, after this change
> > 
> > 
> > Interesting, do you have logs for these failures?
> 
> [#353184 (comment)](https://github.com/NixOS/nixpkgs/pull/353184#issuecomment-2453065193)

Apparently my fixes for skipping some of the accelerate tests were already merged before this PR which breaks them
