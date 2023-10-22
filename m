From: "hughobrien" <hughobrien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yuzu-mainline: 1595 -> 1596, yuzu-ea: 3940 -> 3942
Date: Sun, 22 Oct 2023 13:44:18 +0000
Message-ID: <262679.c1774099707@nixpkgs.nixlore.dev>
In-Reply-To: <262679@nixpkgs.nixlore.dev>
References: <262679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262679#issuecomment-1774099707
X-GitHub-Login: hughobrien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Did mainline really get a new build number, but no new hash? 

That certainly would be non-sensical, I can only sheepishly point at the update script which maybe hit a race condition where one was updated but not the other? It does fetch by tag so possibly a stale read on GitHub's side - but I'm clutching at straws here. I'll run the script again and fix the commit.

> do we really need to update one or two builds ahead?

Could you tell me what you mean by ahead? Ahead of the flatpak releases?
