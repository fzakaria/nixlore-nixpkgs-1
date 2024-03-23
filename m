From: "GameDungeon" <GameDungeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Orca Slicer: Crash after launch
Date: Sat, 23 Mar 2024 21:57:11 +0000
Message-ID: <298252.c2016613103@nixpkgs.nixlore.dev>
In-Reply-To: <298252@nixpkgs.nixlore.dev>
References: <298252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/298252#issuecomment-2016613103
X-GitHub-Login: GameDungeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Deleting config made it work again. It seems what triggered the crash loop was me trying to connect to my printer at "3dprint.local" That probably still shouldn't be triggering a seg-fault. Notably it is still able to connect.

Edit: Despite being able to connect, I tried it again with proper http:// and that fixed it.
