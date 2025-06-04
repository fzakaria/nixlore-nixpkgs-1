From: "mattpolzin" <mattpolzin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bruno: fix build
Date: Wed, 04 Jun 2025 14:19:05 +0000
Message-ID: <413721.c2940226113@nixpkgs.nixlore.dev>
In-Reply-To: <413721@nixpkgs.nixlore.dev>
References: <413721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413721#issuecomment-2940226113
X-GitHub-Login: mattpolzin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > We should probably remove stuff from the inputs at the top of the file too, but I figure it's good to get this merged as a fix and deal with cleanliness whenever.
> 
> 
> 
> I don't see anything unused at the top of the file. If you mean `jq` and `moreutils`, those are still used in `postPatch`

Yeah. Of course. All I can possibly do is blame lack of sleep and pre-coffee thinking and hope that's it or else I'm losing it. 

Thanks.
