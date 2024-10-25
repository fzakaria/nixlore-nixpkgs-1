From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] postgresql: 16.4 -> 17.0
Date: Fri, 25 Oct 2024 19:14:20 +0000
Message-ID: <345260.c2438623484@nixpkgs.nixlore.dev>
In-Reply-To: <345260@nixpkgs.nixlore.dev>
References: <345260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345260#issuecomment-2438623484
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Would it make sense to release 17.0 but still keep 16.x as the default

Did that in #351253 targeting the master branch. Once that is merged, I'll rebase this branch to only contain updating `postgresql: 16.4 -> 17.0` targeting staging.

> Currently fails for me with

Ah, yeah, that happened when testing against an older master branch and then opening the PR against staging... fixed in #351253.

> I excluded the patch with the below diff but now disallowed reference complains about some -dev packages leaking into bin/postgres

My diff in #351253 looks slightly different and I never got those reference errors.
