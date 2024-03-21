From: "fsnkty" <fsnkty@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rofimoji: 6.1.0 -> 6.2.0
Date: Thu, 21 Mar 2024 00:21:45 +0000
Message-ID: <270460.c2010957302@nixpkgs.nixlore.dev>
In-Reply-To: <270460@nixpkgs.nixlore.dev>
References: <270460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270460#issuecomment-2010957302
X-GitHub-Login: fsnkty
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > IMO `with` should only be used when doing stuff like `with lib.maintainers` because everything in the following array will be a part of `lib.maintainers`. Otherwise, I use the longer way to access it, so that it's exactly clear where names are used from.
> >
> > I can change it back if it's not needed.
>
> Personally, I agree, but the Nixpkgs convention seems to be to use `with lib;` and the like more freely. I think we should avoid personal style-changes in pull-requests. The Nix formatting RFC may eventually provide a consistent style-guide, <https://github.com/NixOS/rfcs/pull/166>.

https://github.com/NixOS/nixpkgs/issues/208242

there is good reason to avoid this practice even in small cases imo and personally dont beleive its ill fit for this PR

(tho I am also strongly against `with` just generally :\ )
