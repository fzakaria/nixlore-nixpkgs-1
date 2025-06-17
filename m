From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/22] Feat/build deno package
Date: Tue, 17 Jun 2025 16:36:09 +0000
Message-ID: <407434.c2981051841@nixpkgs.nixlore.dev>
In-Reply-To: <407434@nixpkgs.nixlore.dev>
References: <407434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407434#issuecomment-2981051841
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@aMOPel It seems we needed to revert this. Could you reopen a new PR and set as draft for now? 
@06kellyjac offered some help with resolving the remaining issue that where discovered post-merge. I think they might be better help on that topic than me. 

@emilazy it seems you are a good person to talk to about FOD fetchers (Do you happen to know if we have some guidelines for @aMOPel  adding FOD fetchers?)

EDIT: so far i think the premise is that we must implement a custom fetcher, that is decoupled from deno entirely. We could formalize this requirement. It somehow slipped through my mind because i am mostly doing lib stuff lately ^^. Would be happy to add that to our commit guidelines to prevent errors like this in the future.
