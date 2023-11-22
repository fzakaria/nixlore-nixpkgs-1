From: "nrdxp" <nrdxp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pyqt6: 6.5.2 -> 6.6.0
Date: Wed, 22 Nov 2023 01:30:48 +0000
Message-ID: <264877.c1821948917@nixpkgs.nixlore.dev>
In-Reply-To: <264877@nixpkgs.nixlore.dev>
References: <264877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264877#issuecomment-1821948917
X-GitHub-Login: nrdxp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Is that the right default though? Any package that uses ffado as a build dep probably doesn't want the mixer, and doesn't want to bring in a huge graphical stack as a dependency for no good reason. Whereas as user who does can simple toggle it in their config fairly easily.
> 
> It's not that simple if you want to run it with nix run or the other CLI tools. Plus, toggling the mixer off by default means it doesn't get built/tested by Hydra, so breakages might be found only after a package update.

Makes sense. Probably the best solution is what @K900 seemed to be getting at earlier in separating the ffado bins into their own output.
