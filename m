From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xp-pen-artist-pro-14-gen-2-driver: init at 4.0.4-240815
Date: Thu, 17 Oct 2024 09:19:07 +0000
Message-ID: <347984.c2419007357@nixpkgs.nixlore.dev>
In-Reply-To: <347984@nixpkgs.nixlore.dev>
References: <347984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347984#issuecomment-2419007357
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Sorry if I'm being stupid, but I wanted to clarify the status of the package request. Is the plan to integrate the driver into the existing module? Also, regarding my next steps, you mentioned that the package request can be closed, but should I take any action beyond that? And finally, I was just a bit concerned that development might have stalled given the lack of comments over the last couple days. I don’t want to seem bothersome, but I’d appreciate any information you can share, this software is pretty important to me.
> 
> Also, I just wanted to say thank you for taking the time to assist me.

If you want to use the v4 driver for yourself, you can with the previous test command (I don't plan on deleting this branch yet, but you can make a copy of it in your own nixpkgs fork if you wish).

My plan is to get the more polished https://github.com/NixOS/nixpkgs/pull/285660 PR merged first (that has a proper NixOS module and better driver names that are device independent), preferably with the v4 driver, but it likely won't happen as the author doesn't have much time to work on it. If that won't include the v4 driver, I'll make a PR for it.
If that PR won't get much attention I'll consider taking it over.
This will take time, but I want to avoid making a bunch of aliases because as a user I'd be annoyed (eg. `xp-pen-artist-pro-14-gen-2-driver` package getting into nixpkgs, then getting renamed to `xppen_4` in a few days).
