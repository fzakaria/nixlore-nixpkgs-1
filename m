From: "dezren39" <dezren39@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] wrangler: init at 3.62.0
Date: Sat, 06 Jul 2024 20:15:58 +0000
Message-ID: <322573.c2211951380@nixpkgs.nixlore.dev>
In-Reply-To: <322573@nixpkgs.nixlore.dev>
References: <322573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322573#issuecomment-2211951380
X-GitHub-Login: dezren39
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@seanrmurphy my main issue with the old one is it was also broken, at least on my machine, and when I started this pr it was just to update hash so that it would build at all (but still broken for me, something about unenv.)

I would be fine making another package name, whatever makes sense to people who commit here more often.

I like the idea of a regularly updated flake but don't know about personally managing that, also I don't know that we can pull flakes into nixpkgs and so we'd still want a wrangler here, just one that is updated maybe at a slower cadence. Ideally cloudflare would accept a pr for a flake into their repo but some are resistant to that and if so then another repo for community managed wrangler flake would probably be needed? 

The update script looked like it technically worked, making the update process easier, but at least for a while would need to be tested after each update. If this were to merge I could commit to manually make PR updates for hashes roughly every month for some time.
