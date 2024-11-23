From: "joygnu" <joygnu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] noriskclient-launcher: init at 0.5.16
Date: Sat, 23 Nov 2024 11:33:21 +0000
Message-ID: <350966.c2495448570@nixpkgs.nixlore.dev>
In-Reply-To: <350966@nixpkgs.nixlore.dev>
References: <350966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350966#issuecomment-2495448570
X-GitHub-Login: joygnu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > > > @genga898 I was able to launch the client by setting the Java path in the `.config/noriskclient/options.json` file to the Nix store.
> > > 
> > > 
> > > Does it fully work now or still has the same issue?
> > 
> > 
> > I built it in a VM but encountered an error related to OpenGL. After enabling OpenGL, I observed the same behavior as in this issue ([NoRiskClient/issues#526](https://github.com/NoRiskClient/issues/issues/526)), although in this instance, it wasn't an AppImage.
> 
> Could you share the logs kindly

Sure! Here are the logs: https://kappa.lol/FZDTA.
