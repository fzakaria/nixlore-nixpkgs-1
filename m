From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] go-chromecast: fix build by using `buildGo122Module`
Date: Sat, 02 Nov 2024 12:21:14 +0000
Message-ID: <353037.c2452973534@nixpkgs.nixlore.dev>
In-Reply-To: <353037@nixpkgs.nixlore.dev>
References: <353037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353037#issuecomment-2452973534
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I found out an alternative fix would be to just use go 1.22 with `buildGo122Module` instead. Would that be better? Sorry, no go expert ;)

A little better, I think. But we still hope that upstream will fix it eventually, because Go versions are updated very quickly and we will not provide support for deprecated versions.
