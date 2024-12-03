From: "Petingoso" <Petingoso@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ludusavi: 0.25.0 -> 0.27.0
Date: Tue, 03 Dec 2024 16:27:53 +0000
Message-ID: <361263.c2515030210@nixpkgs.nixlore.dev>
In-Reply-To: <361263@nixpkgs.nixlore.dev>
References: <361263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361263#issuecomment-2515030210
X-GitHub-Login: Petingoso
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> There's another PR for ludusavi as well. #358080
> 
> There are some differences between the two; can they be reconciled into one PR?

You're right, I was distracted trying to get the recent version running that I did not pause to search for any PRs.

I do not think reconciling would make sense as the changes are almost the same(add atkmm,gtk3,...;  fix the assets paths) being the only diverging aspects the addition of Cairo and pango plus formatting.

Thanks for the heads up, I'll be closing this PR
