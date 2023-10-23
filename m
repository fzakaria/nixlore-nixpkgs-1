From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python311Packages.fiona: 1.9.4.post1 -> 1.9.5
Date: Mon, 23 Oct 2023 13:01:15 +0000
Message-ID: <262886.c1775142082@nixpkgs.nixlore.dev>
In-Reply-To: <262886@nixpkgs.nixlore.dev>
References: <262886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262886#issuecomment-1775142082
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Looks like `hdf5` needs to be fixed:
> 
> This is out of the scope of this PR though, right ?

Definitely. `python311Packages.fiona` was already [failing on staging-next](https://hydra.nixos.org/job/nixpkgs/staging-next/python311Packages.fiona.x86_64-darwin/all) due to `netcdf`, so on master, it's not a regression from this PR.
