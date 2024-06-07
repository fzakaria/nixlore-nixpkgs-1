From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] webp-pixbuf-loader: fix cross-comilation
Date: Fri, 07 Jun 2024 12:26:24 +0000
Message-ID: <315119.c2154732431@nixpkgs.nixlore.dev>
In-Reply-To: <315119@nixpkgs.nixlore.dev>
References: <315119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315119#issuecomment-2154732431
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Upstream thinks this is not necessary because the icon cache will be build with host binaries during the package process anyway.
> 
> Sure, but I was talking about `gdk-pixbuf-thumbnailer`, not icon cache. I do not see why that could not be cross-compiled.

Afaik they have some icon cache file that is required for thumbnailer to build. It didn't see a trivial fix for that. Just removing the is cross conditions didn't solve this.

> 
> > Linked to the upstream issue.
> 
> I do not see any such link.

I linked to this commit:
https://gitlab.gnome.org/GNOME/gdk-pixbuf/-/commit/fc37708313a5fc52083cf10c9326f3509d67701f
