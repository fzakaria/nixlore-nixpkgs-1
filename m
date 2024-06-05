From: "juliendiot42" <juliendiot42@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] (rPackages.buildRPackage): bypass requireX on darwin (macOS) platforms
Date: Wed, 05 Jun 2024 00:44:14 +0000
Message-ID: <316086.c2148635484@nixpkgs.nixlore.dev>
In-Reply-To: <316086@nixpkgs.nixlore.dev>
References: <316086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316086#issuecomment-2148635484
X-GitHub-Login: juliendiot42
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jbedo I understand, my assumptions was wrong then, thank you.

I am sorry, I don't think I would be able to help for that as I am not familiar with such graphics device software nor MacOS.  
After a very quick search I found [XQuartz](https://github.com/XQuartz) which "provides support for X11 on macOS" ([available in nixpkgs](https://github.com/NixOS/nixpkgs/blob/nixos-24.05/pkgs/servers/x11/xquartz/default.nix#L98)), if this could help...

What I can do for this PR could be to mark packages "requiring X" broken on Darwin platforms as it is the current state and rename of this PR to something like *"mark R-packages requiring X as broken on Darwin platform"*. However if you prefer to close the PR, as it doesn't add much, I understand.

Eventually I think it may be good to open an issue to describe this problem so that it is explicitly mentioned. It may help people to find resources on that, or find possible contributors able to provide a proper fix.

I have undo the reformat.
