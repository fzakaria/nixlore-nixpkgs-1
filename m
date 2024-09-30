From: "JulienMalka" <JulienMalka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] inochi-creator: 0.8.5 -> 0.8.6; inochi-session: 0.8.4 -> 0.8.7
Date: Mon, 30 Sep 2024 17:58:58 +0000
Message-ID: <343027.c2383838773@nixpkgs.nixlore.dev>
In-Reply-To: <343027@nixpkgs.nixlore.dev>
References: <343027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343027#issuecomment-2383838773
X-GitHub-Login: JulienMalka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > I think there is no `0.8.7` for inochi-creator, maybe it got deleted ?
> 
> The versioning is a bit funky here: inochi-creator was ahead in version because 0.8.5 was a bugfix, so when inochi-creator 0.8.6 released inochi-session went from 0.8.4 to 0.8.6 to have their version synced. But then inochi-session had a bugfix, which became 0.8.7.

I am just pointing out that in the code, you try to update `inochi-creator` to `0.8.7` which does not exist
