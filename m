From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: Beyond All Reason
Date: Fri, 27 Sep 2024 06:52:48 +0000
Message-ID: <343597.c2378528743@nixpkgs.nixlore.dev>
In-Reply-To: <343597@nixpkgs.nixlore.dev>
References: <343597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/343597#issuecomment-2378528743
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I looked at the documented steps to build the game and... it's truly a mess of circular dependencies and dogfooding — in order to build BAR, you have to build Chobby, which relies on an existing copy of Chobby... Let's see if the new lobby makes this slightly less painful

EDIT: Looks like it might be feasible to package the new lobby, and then one can download the game from there
