From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgs/by-name/{u,v,w,x,y,z}*: migrate to pyproject = true
Date: Sun, 13 Jul 2025 15:45:35 +0000
Message-ID: <424841.c3067121914@nixpkgs.nixlore.dev>
In-Reply-To: <424841@nixpkgs.nixlore.dev>
References: <424841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424841#issuecomment-3067121914
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Or, the thing that happened the most often: the packages that used non python deps in their `propagatedBuildInputs`.
> I didn't wanna mess with non-python `propagatedBuildInputs`.
> Maybe they are abusing the fact that `PATH` also gets populated from there.
> Maybe they actually want it propagated.

How about moving the python deps from `propagatedBuildInputs` to `dependencies` and keeping the non-python deps in `propagatedBuildInputs`? This could be cleaned up some other time.
