From: "hraban" <hraban@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacs: add mailutils support
Date: Tue, 26 Mar 2024 17:09:01 +0000
Message-ID: <291209.c2021010078@nixpkgs.nixlore.dev>
In-Reply-To: <291209@nixpkgs.nixlore.dev>
References: <291209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291209#issuecomment-2021010078
X-GitHub-Login: hraban
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > just try out your patch as if it were applied to my existing nixpkgs, say nixpkgs-unstable
> 
> For this purpose, I use a local nixpkgs repo:
> 
>     1. create a new branch starting at the commit of your current system
> 
>     2. fetch patches: `git fetch upstream pull/253227/head`
> 
>     3. cherry-pick patches
> 
>     4. build Emacs using that local nixpkgs repo

Same, but clearly a departure from how easy it is to do "forward overlays" if that makes sense. It's fine for dev I guess, but if I want to actually start using this in existing systems, this doesn't really work. Meanwhile I use PR-based overlays all the time in my own config.
