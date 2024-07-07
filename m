From: "Qyriad" <Qyriad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Superfluous use of `finalAttrs.{pname,version}` introducing overriding traps
Date: Sun, 07 Jul 2024 04:49:08 +0000
Message-ID: <310373.c2212321354@nixpkgs.nixlore.dev>
In-Reply-To: <310373@nixpkgs.nixlore.dev>
References: <310373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/310373#issuecomment-2212321354
X-GitHub-Login: Qyriad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Well I am doing some experiments, and indeed it is way superior:
> 
> > 
> 
> > #322093 #321056
> 
> 
> 
> Be careful. You don't know when the gnome people will come up with a project naming "sources".

In all seriousness a problem of this nature is a genuine possibility, but prefixing simply named non-package arguments with an underscore, e.g. `_src` or `_sources`, would probably be a sufficient guard.
