From: "superRFstrat" <superRFstrat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mesa: 25.0.5 -> 25.1.1
Date: Thu, 15 May 2025 20:17:01 +0000
Message-ID: <399388.c2884957699@nixpkgs.nixlore.dev>
In-Reply-To: <399388@nixpkgs.nixlore.dev>
References: <399388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399388#issuecomment-2884957699
X-GitHub-Login: superRFstrat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey guys!  Idk what's going on with the mesa gitlab, but it looks like 25.0.6 may contain more recent fixes than 25.1.0.  It doesn't make a ton of sense to me, but their 25.0.6 branch has received updates for DOOM: The Dark Ages as recently as 2 days ago.  I can't find those same commits in 25.1.0.  There may be no need for the fixes in these commits, given the higher version number as context.  They may be working backwards for support on distros that haven't implemented 25.1.0.  I don't know for sure, but I wanted to pass the info along since a lot of people will be stoked for this PR to go through, since new game happened haha.

Here's the commit in 25.0.6 that has me asking questions, in case anyone would like to paint the whole picture for me: https://gitlab.freedesktop.org/mesa/mesa/-/commit/45235bf73c741271974d34b6d9024fbad589d3fb

Thanks in advance, or hope this helps!  Whichever is applicable.
