From: "jchv" <jchv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ruffle_desktop doesn't properly get current time due to "deterministic" build feature
Date: Tue, 13 Feb 2024 04:03:04 +0000
Message-ID: <285887.c1940389646@nixpkgs.nixlore.dev>
In-Reply-To: <285887@nixpkgs.nixlore.dev>
References: <285887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/285887#issuecomment-1940389646
X-GitHub-Login: jchv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm... I kind of agree with you, maybe it really is senseless to bother building exporter and friends when all most people want is the player. It'd be nice to have them in nixpkgs, but if we switch over to symlinkJoin with separate derivations, a lot of overlapping code will just get compiled multiple times for no benefit to many users. I wonder if there's a good way to eat our cake and have it too. I'll try to find some prior art.
