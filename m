From: "b-rodrigues" <b-rodrigues@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rPackages.rmsb: fix configure error
Date: Sun, 03 Mar 2024 12:29:59 +0000
Message-ID: <292916.c1975144972@nixpkgs.nixlore.dev>
In-Reply-To: <292916@nixpkgs.nixlore.dev>
References: <292916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292916#issuecomment-1975144972
X-GitHub-Login: b-rodrigues
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > ```
> >     rmsb = [ pkgs.rPackages.rstantools ];
> > ```
> 
> Did this go in packagesWithNativeBuildInputs?

yes, but I was under the impression that what goes under nativeBuildInputs won't be available in the env, but is only used for building. Isn't that what buildinputs are for?
