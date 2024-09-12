From: "NyCodeGHG" <NyCodeGHG@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] steamvr: init
Date: Thu, 12 Sep 2024 11:43:28 +0000
Message-ID: <341095.c2346063858@nixpkgs.nixlore.dev>
In-Reply-To: <341095@nixpkgs.nixlore.dev>
References: <341095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341095#issuecomment-2346063858
X-GitHub-Login: NyCodeGHG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > This looks pretty cool, but is there an advantage in using this over using SteamVR from the steam client? (also fetchSteam in nixpkgs is nice)
> 
> SteamVR inside Steam's fhsenv suffers from #217119, which means you won't be able to use asynchronous reprojection without bad workarounds.

Ah, i see. thank your for explaining :)
