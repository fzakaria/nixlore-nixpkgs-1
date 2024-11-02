From: "zi3m5f" <zi3m5f@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] go-chromecast: fix build by using `buildGo122Module`
Date: Sat, 02 Nov 2024 12:18:34 +0000
Message-ID: <353037.c2452972863@nixpkgs.nixlore.dev>
In-Reply-To: <353037@nixpkgs.nixlore.dev>
References: <353037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353037#issuecomment-2452972863
X-GitHub-Login: zi3m5f
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I found out an alternative fix would be to just use go 1.22 with `buildGo122Module` instead.
Would that be better?
Sorry, no go expert ;)
