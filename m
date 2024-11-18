From: "fpringle" <fpringle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] postgresql: split -lib and -dev outputs cleanly
Date: Mon, 18 Nov 2024 14:38:02 +0000
Message-ID: <294504.c2483240695@nixpkgs.nixlore.dev>
In-Reply-To: <294504@nixpkgs.nixlore.dev>
References: <294504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294504#issuecomment-2483240695
X-GitHub-Login: fpringle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > > With a bit of patching (of which I have a working PoC already), this will allow us to build postgresql (at least libpq, but possibly even more) in `pkgsStatic` - which is probably the biggest thing that didn't work so far and why a separate libpq package was asked for in the first place.
> > 
> > 
> > @wolfgangwalther did you manage to find a way to build `libpq` in `pkgsStatic`?
> 
> Yes, see #345289.

Thanks very much :)
