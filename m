From: "Sixstring982" <Sixstring982@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.poll: init at 0.3.1
Date: Mon, 25 Dec 2023 20:06:05 +0000
Message-ID: <276114.c1869103716@nixpkgs.nixlore.dev>
In-Reply-To: <276114@nixpkgs.nixlore.dev>
References: <276114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276114#issuecomment-1869103716
X-GitHub-Login: Sixstring982
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > > The `kqueue` input must be propagated.
> > 
> > 
> > Sounds good!
> > For future reference, how can you tell that it needs to be propagated?
> 
> When you build it you can check in the META file (if I remember the name correctly) to see what packages are "required", those are needed at runtime and should be propagated.
> 
> I should really write a blog post about these small tips and tricks that you pick up over time.

Excellent -- good to know! Thanks for the tip!
