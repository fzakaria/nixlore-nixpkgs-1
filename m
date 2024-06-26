From: "Frontear" <Frontear@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] stevenblack-blocklist: rev bump and improvements of module + package
Date: Wed, 26 Jun 2024 21:37:55 +0000
Message-ID: <321649.c2192667486@nixpkgs.nixlore.dev>
In-Reply-To: <321649@nixpkgs.nixlore.dev>
References: <321649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321649#issuecomment-2192667486
X-GitHub-Login: Frontear
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Probably should split the package and module changes of the last commit into its own logically separated commits.
> 
> Something like
> 
> `stevenblack-blocklist: separate outputs, fix module` ->
> 
> * `stevenblack-blocklist: split host files into their own outputs`
> * `nixos/stevenblack:  allow usage of specific outputs`

Done!
