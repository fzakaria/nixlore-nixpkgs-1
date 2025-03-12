From: "0xTheFr34k" <0xTheFr34k@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] exegol: 4.3.9 -> 4.3.10
Date: Wed, 12 Mar 2025 14:18:22 +0000
Message-ID: <389092.c2718054821@nixpkgs.nixlore.dev>
In-Reply-To: <389092@nixpkgs.nixlore.dev>
References: <389092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389092#issuecomment-2718054821
X-GitHub-Login: 0xTheFr34k
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > ```
> > dependencies = [
> >     "docker~=7.1.0",
> >     "requests~=2.32.3",
> >     "rich~=13.7.1",
> >     "GitPython~=3.1.43",
> >     "PyYAML>=6.0.2",
> >     "argcomplete~=3.5.0",
> >     "tzlocal~=5.2; platform_system != 'Linux'"
> > ]
> > ```
> > 
> > 
> >     
> >       
> >     
> > 
> >       
> >     
> > 
> >     
> >   
> > it fails due to [this](https://github.com/ThePorgs/Exegol/blob/c68da65fe72b820c4d95133392f2c5eca2adf1ac/pyproject.toml#L28C1-L36C2) I'll add the tzlocal to the dependency list
> 
> Can you please be a bit more specific? What you're showing here are the dependencies, why would it fails because of that?

I just confirmed that the tzlocal its on the exegol repo in dependencies and its only for arch like darwin and that what exactly happens since my arch is linux it works fine and on darwin the tzlocal is missing
