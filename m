From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] haskellPackages: update stackage and hackage
Date: Mon, 18 Mar 2024 12:14:07 +0000
Message-ID: <296524.c2003753594@nixpkgs.nixlore.dev>
In-Reply-To: <296524@nixpkgs.nixlore.dev>
References: <296524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296524#issuecomment-2003753594
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jvanbruegge I am very sorry. That is a "known" regression. I normally have the rule to keep ghcide building on all supported hls versions at all times. But in this case I saw no real other option than to break it for a few days.
ghc had a breaking API change from 9.8.1 to 9.8.2 which broke ghcide 2.6.0.0. I noticed this problem right before the haskell-updates merge on Saturday. The only possible fix would have been to update the hackage pin which would have delayed that long awaited merge for quite some time. 

I hope we can get this update in as fast as possible which will contain the fix.

otoh it is good to know for me that people are actually using hls on other ghc versions.
Anyway the answer to your questions is: Yes it is generally possible. We do it nearly all the time you noticed the exception to the rule.
