From: "arminius-smh" <arminius-smh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: heroic: seems to try and launch /usr/bin/umu-run
Date: Tue, 15 Jul 2025 13:50:36 +0000
Message-ID: <424418.c3073683675@nixpkgs.nixlore.dev>
In-Reply-To: <424418@nixpkgs.nixlore.dev>
References: <424418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/424418#issuecomment-3073683675
X-GitHub-Login: arminius-smh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@aidalgol I'm not sure if this could be related, however could this maybe be a reason why I can't run heroic games added to steam that use umu?

I can launch my games from heroic with umu-launcher + proton-ge just fine, even launching
`heroic --no-gui --no-sandbox "heroic://launch?appName=1863535689&runner=gog"` from my terminal launches the game just fine, however when a game is added to steam and it uses umu-launcher + proton-ge it fails to launch.

If I change the proton version to normal wine/or disable umu and check "use steam runtime", the game launches normally from heroic, via the cmd *and* from the steam shortcut
