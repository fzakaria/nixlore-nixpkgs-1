From: "GameDungeon" <GameDungeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] technitium-dns-server: undo split / re-merge library and server
Date: Sat, 22 Feb 2025 00:07:39 +0000
Message-ID: <365428.c2675854135@nixpkgs.nixlore.dev>
In-Reply-To: <365428@nixpkgs.nixlore.dev>
References: <365428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365428#issuecomment-2675854135
X-GitHub-Login: GameDungeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Having the two packages split is pointless. The library package is useless without this one, so it just adds an extra package cluttering up the nixpkgs repo. It just increases the maintenance burden by splitting the files up the files into different locations (possibly messing with updates too as both packages now need to be updated at the same time), for literally zero benefit. Generally it isn't a good idea to stand between maintainers and the packages they maintain without a good reason either.
