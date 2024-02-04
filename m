From: "abathur" <abathur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xdg-utils: unstable-2022-11-06 -> 1.2.0, resholve
Date: Sun, 04 Feb 2024 02:49:02 +0000
Message-ID: <285233.r1861204313@nixpkgs.nixlore.dev>
In-Reply-To: <285233@nixpkgs.nixlore.dev>
References: <285233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285233#pullrequestreview-1861204313
X-GitHub-Login: abathur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Almost all of these are short comments just to double-check on some of the `fake` entries.

When I was comparing your PR with my old WIP, I noticed you had a fake for something that I'd found an input for.

I imagine you may be faking most or all of them for good reasons (especially since I see DE/WM stuff in this list; maybe alternates for something you are already supplying, broken atm, blow up closure size, only useful if you change de/wm, etc.), so I think it would be good to comment why (on each, or maybe group) so it's more obvious what to do or not do with them in the future. 

(Seems like someone using another DE/WM might want to override to set an option enabling commands related to one and disabling for another?)

I only commented on the first instance of each of these.
