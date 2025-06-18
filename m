From: "vincentbernat" <vincentbernat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] caddy: added support for plugin alias handling
Date: Wed, 18 Jun 2025 19:14:51 +0000
Message-ID: <417247.c2985425459@nixpkgs.nixlore.dev>
In-Reply-To: <417247@nixpkgs.nixlore.dev>
References: <417247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417247#issuecomment-2985425459
X-GitHub-Login: vincentbernat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > I don't mind the feature but I have a hard time understanding why you don't just reference the fork directly.
> 
> You mean in my example, to just use the forked repo URL and not prefix it with the original URL? I tried that actually, but then the build phase failed, if I remember correctly.

Yes, that what I meant. But now I understand you can't just do that in Go as the code also contains the reference to the orignal name (at least `go.mod`). So, nevermind!
