From: "smancill" <smancill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] glm: 0.9.9.8 -> 1.0.1, opensplat: 1.1.2 -> 1.1.3, fix frogatto's engine's build
Date: Sat, 18 May 2024 20:45:52 +0000
Message-ID: <308253.c2118999019@nixpkgs.nixlore.dev>
In-Reply-To: <308253@nixpkgs.nixlore.dev>
References: <308253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308253#issuecomment-2118999019
X-GitHub-Login: smancill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Or is there any other reason this should be on staging?
> 
> This PR causes quite a few large rebuilds. I am not sure what the threshold for moving a change to staging usually is, but this one is probably on the edge :D

From the CONTRIBUTING docs:

> As a rule of thumb, if the number of rebuilds is over 500, it can be considered a mass rebuild.

If you agree, I think we can go ahead and merge this.
