From: "SuperSamus" <SuperSamus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] treewide: remove `multiArch=false` and wrong usage of `extraPkgs`
Date: Wed, 24 Apr 2024 20:49:05 +0000
Message-ID: <279260.c2075815484@nixpkgs.nixlore.dev>
In-Reply-To: <279260@nixpkgs.nixlore.dev>
References: <279260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279260#issuecomment-2075815484
X-GitHub-Login: SuperSamus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So, I just noticed that there are other packages that do `extraPkgs = pkgs: appimageTools.defaultFhsEnvArgs.multiPkgs pkgs;`, which I didn't notice before because they didn't set `multiArch = false;` (the only thing I searched for).
I guess I should make a separate commit for that. Or an entirely different PR.

What do you say?
