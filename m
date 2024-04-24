From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] appimageTools.wrapAppImage: remove version from `pname`
Date: Wed, 24 Apr 2024 11:11:30 +0000
Message-ID: <271071.c2074696571@nixpkgs.nixlore.dev>
In-Reply-To: <271071@nixpkgs.nixlore.dev>
References: <271071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271071#issuecomment-2074696571
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

All commits that touch the same attrpath have already been squashed. 

I reworded the treewide commit, adding context, sorry for missing that. 
The `don't set name to null` commits both fix eval errors and not build errors, as such i consider them separate from the treewide and did not squash them.
The badlion-client commit has a different author, i avoid squashing it to preserve attribution.
