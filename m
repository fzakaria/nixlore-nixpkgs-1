From: "reinux" <reinux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Emergency mode needs to provide network access
Date: Tue, 09 Dec 2025 21:57:34 +0000
Message-ID: <295773.c3634453376@nixpkgs.nixlore.dev>
In-Reply-To: <295773@nixpkgs.nixlore.dev>
References: <295773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/295773#issuecomment-3634453376
X-GitHub-Login: reinux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

More broadly, low-budget open source projects seem to be plauged by a class of bugs which [will most certainly be catastrophic for a large number of people someday](https://github.com/home-assistant/core/issues/137787), but that no one wants to address because they aren't immediate concerns save for a small proportion of people who happen to be bit by it early.

I imagine part of the problem is a result of resource constraints, but I think it's also a cultural issue where the churn in this industry is so fast that a lot of organizations have simply given up building anything to last.

As much as I'd like to, I simply cannot, in good conscience, use or recommend using nixos in production environments as long as this problem persists.
