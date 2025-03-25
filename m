From: "jiriks74" <jiriks74@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] trakkr: init at 0.1.7
Date: Tue, 25 Mar 2025 17:34:20 +0000
Message-ID: <386708.c2752037273@nixpkgs.nixlore.dev>
In-Reply-To: <386708@nixpkgs.nixlore.dev>
References: <386708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386708#issuecomment-2752037273
X-GitHub-Login: jiriks74
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Not sure how much you as the packager can do about this, but this program doesnt work at all currently. 

I'd have to either learn Electron and patch a file dialog into it or assume that the end user uses steam and make a symlink at start as the path is predictable when installed through steam. 

> For me it tries to check in `/home/aki/Saved Games/Frontier Developments/Elite Dangerous` which is the home of my user, followed by the path like it wold be on windows, but that obviously doesnt exist like that on Linux.

Yes, I'm aware of this. A symlink into `Saved Games in the game's prefix fixes this. That's how I've been using it so far.

> If this isnt fixable with packaging alone, please make an issue upstream. 

I think i did. But it's been some time so I'll check.
