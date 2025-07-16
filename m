From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: python310Packages.numpy
Date: Wed, 16 Jul 2025 20:16:55 +0000
Message-ID: <425456.c3080281171@nixpkgs.nixlore.dev>
In-Reply-To: <425456@nixpkgs.nixlore.dev>
References: <425456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/425456#issuecomment-3080281171
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > I would submit a patch to change the `pythonOlder` call to indicate the deprecation of 3.10
> 
> That would be a good idea.

I'm a bit confused - the following doesn't work?

https://github.com/NixOS/nixpkgs/blob/4ee1354ae6ae144d43f60e062387450f56eb3e82/pkgs/development/python-modules/numpy/2.nix#L65
