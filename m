From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] check-cherry-picks.sh: "pass" commit differences but post check-run with warning
Date: Sun, 21 Apr 2024 11:05:33 +0000
Message-ID: <305628.c2068004404@nixpkgs.nixlore.dev>
In-Reply-To: <305628@nixpkgs.nixlore.dev>
References: <305628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305628#issuecomment-2068004404
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That bothers me too, though it's actually worse - sometimes it gets displayed under something even more confusing, like "Check whether nix files are parseable". I've dismissed it as general github action jankiness (note also how setting the `details_url` also has no apparent effect, leading me to include the explicit "See diffs" link).

It's definitely not the first time I've seen such weirdness in github checks, but I'd love it if some expert could tell me what's going on.
