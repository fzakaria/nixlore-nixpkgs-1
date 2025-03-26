From: "GameDungeon" <GameDungeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] {recon-ng,xdg-desktop-portal}: use replaceVars instead of substituteAll
Date: Wed, 26 Mar 2025 10:50:42 +0000
Message-ID: <393361.c2753992833@nixpkgs.nixlore.dev>
In-Reply-To: <393361@nixpkgs.nixlore.dev>
References: <393361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393361#issuecomment-2753992833
X-GitHub-Login: GameDungeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I originally based my recon-ng pr on another package that used substituteAll before the treewide swap. It just took a while to get merged, so it wasn't caught. As less and less packages use it, it should fade away naturally. 

Maybe a note in the Nixpkgs docs would be helpful?
