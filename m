From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] eslint: fix darwin; eslint: 9.9.1 -> 9.10.0
Date: Sun, 08 Sep 2024 14:15:17 +0000
Message-ID: <340396.c2336703210@nixpkgs.nixlore.dev>
In-Reply-To: <340396@nixpkgs.nixlore.dev>
References: <340396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340396#issuecomment-2336703210
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> How did you fix darwin support? Do we need to generate package-lock.json on darwin which would work on both platforms or can we do "npm install" in multi arch mode?
> 
> A comment on that in the postPatch phase would be good

All I did was generate it from my macbook and tested on my desktop and it ended up working. But, it seems like the x64-darwin dependencies fail to build still... regardless of how the lock-file is generated.
