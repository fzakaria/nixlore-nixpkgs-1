From: "tebriel" <tebriel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vikunja: 0.20.x -> 0.21.0
Date: Tue, 05 Dec 2023 20:09:19 +0000
Message-ID: <265875.c1841539995@nixpkgs.nixlore.dev>
In-Reply-To: <265875@nixpkgs.nixlore.dev>
References: <265875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265875#issuecomment-1841539995
X-GitHub-Login: tebriel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > probably a good idea, this got stalled because their gitea instance couldn't ever generate tarballs of the release so I couldn't download the updates.
> 
> The code is also mirrowed on GitHub, might be a good idea to switch the src to there when 22.0 is released aswell.

I tried this but all the go packages reference back to their gitea instance so we'd still be dependent on it as they're not vendored. (I'm not super well versed in nixos packaging so lmk if I'm off base here!)
