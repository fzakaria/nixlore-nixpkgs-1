From: "6t8k" <6t8k@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] audacity: 3.4.1 -> 3.4.2
Date: Fri, 17 Nov 2023 03:29:10 +0000
Message-ID: <267963.c1815693627@nixpkgs.nixlore.dev>
In-Reply-To: <267963@nixpkgs.nixlore.dev>
References: <267963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267963#issuecomment-1815693627
X-GitHub-Login: 6t8k
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@wegank It turns out I had actually not set `programs.sway.wrapperFeatures.gtk = true;` on my system.
Now I do, and there is no crash anymore with [fa90296](https://github.com/NixOS/nixpkgs/pull/267963/commits/fa902960470b40a5efb1862f8e5f0d39709cd863), ~~so I think it was actually fine after all.~~

~~Rookie mistake, sorry for the noise ^^;~~
