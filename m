From: "ahoneybun" <ahoneybun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] quick-webapps: init at 0-unstable-2024-08-05
Date: Mon, 05 Aug 2024 14:39:57 +0000
Message-ID: <322226.c2269241867@nixpkgs.nixlore.dev>
In-Reply-To: <322226@nixpkgs.nixlore.dev>
References: <322226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322226#issuecomment-2269241867
X-GitHub-Login: ahoneybun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > > Yes, but you are using the name to derive the repo. And look at the current repo.
> > 
> > 
> > Sorry I don't follow?
> 
> The `repo` argument of the `fetchFromGitHub` function is derived from `pname`, meaning the `src` points to a not anymore existing github repo. Which makes it impossible to build the package.

It built fine for me? I think I'm following but the logic of how it is currently tracks.
