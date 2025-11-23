From: "viraptor" <viraptor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Reaper's "Show REAPER resource path in finder/explorer" button is non-functional
Date: Sun, 23 Nov 2025 10:07:37 +0000
Message-ID: <341752.c3567755750@nixpkgs.nixlore.dev>
In-Reply-To: <341752@nixpkgs.nixlore.dev>
References: <341752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/341752#issuecomment-3567755750
X-GitHub-Login: viraptor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Finally digging into this and I don't think I have a better solution than @pancaek . I was hoping to get the right version of swell somehow to make sure the result is compatible, but there's not enough information to go on to figure out what's included in the reaper build. So the next best thing is to patch libswell and replace it.
