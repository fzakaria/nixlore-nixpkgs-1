From: "hraban" <hraban@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacs: add mailutils support
Date: Tue, 26 Mar 2024 18:18:16 +0000
Message-ID: <291209.c2021167900@nixpkgs.nixlore.dev>
In-Reply-To: <291209@nixpkgs.nixlore.dev>
References: <291209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291209#issuecomment-2021167900
X-GitHub-Login: hraban
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit



> > I don't want to cherry-pick changes from a PR on my own branch, I just want to use the PR itself
> 
> Maybe `applyPatches` is what you are looking for? It works pretty well if
> 
>     * you only use Nixpkgs packages but not other things such as modules
> 
>     * your patches have no conflict (otherwise messing with git is inevitable)
The fact that it's a pr, or even in git at all, is a bit of a red herring. It's the wrong layer of abstraction to keep this generalizable. I was hypothesizing about a pure Nix solution.
> 
> > In the end they would both use overlays
> 
> I do not think overlays can be used to apply PRs which change modules.

It's a shame that there's no "reverse callPackage" functionality. 🤷
