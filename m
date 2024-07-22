From: "StillToad" <StillToad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] manuskript: fix broken Python dependencies, add me as maintainer
Date: Mon, 22 Jul 2024 23:34:05 +0000
Message-ID: <329075.c2243983248@nixpkgs.nixlore.dev>
In-Reply-To: <329075@nixpkgs.nixlore.dev>
References: <329075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329075#issuecomment-2243983248
X-GitHub-Login: StillToad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> interesting. I wasn't able to find any pointers at the upstream project, nor any patches. I guess it is the easiest way to use the older `python311Packages`. Please don't use a specific version on `manuskript` but change it in `top-level/all-packages.nix` like so:
> 
> ```
>   manuskript = libsForQt5.callPackage ../applications/editors/manuskript {
>     python3Packages = python311Packages;
>   };
> ```
> 
> If you can re-arrange your commit history like so would be awesome:
> 
> 1. maintainers: add strawbee
> 2. manuskript: override python version
> 3. manuskript: add strawbee as maintainer

I *think* that should do it. I've not really used git on a project with more than a few members before, so this has very much been a learning experience.
