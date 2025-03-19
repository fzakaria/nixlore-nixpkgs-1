From: "pancaek" <pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] reaper-reapack-extension: init at 1.2.5
Date: Wed, 19 Mar 2025 08:32:28 +0000
Message-ID: <383221.c2735727636@nixpkgs.nixlore.dev>
In-Reply-To: <383221@nixpkgs.nixlore.dev>
References: <383221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383221#issuecomment-2735727636
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's not something I've ever come across, at least. Most of what's on reapack is built from reaper's own scripting/actions utilities, so I don't think we'll run into those sort of issues. 

If they did arise somewhere one would just need to supply a forked repository inside of reapack to fix paths or whatnot for a given tool (but again, I don't think this should come up).

I also happen to know from poking through the reaper derivation that it already is set up to work with reapack itself, so barring some really strange interaction, we should be set.
