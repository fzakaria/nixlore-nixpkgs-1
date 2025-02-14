From: "pmeinhold" <pmeinhold@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: scipopt
Date: Fri, 14 Feb 2025 11:07:17 +0000
Message-ID: <340179.c2659006603@nixpkgs.nixlore.dev>
In-Reply-To: <340179@nixpkgs.nixlore.dev>
References: <340179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/340179#issuecomment-2659006603
X-GitHub-Login: pmeinhold
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> We're the only distro that has a package called `scip` which doesn't point to https://github.com/scipopt/scip/. See https://repology.org/project/scip/versions. I think we should rename our scip package. cc [@figsoda](https://github.com/figsoda)

I am trying to get the whole SCIP Optimization Suite packaged, where I thought the naming scheme `scipopt-<package>` and hence `scipopt-scip` would be good: #374527

Renaming the current `scip` would be nice anyways, because one might possibly confuse it with the optimizer if coming from another distro.
