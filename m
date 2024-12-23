From: "gytis-ivaskevicius" <gytis-ivaskevicius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: jetbrains.idea-community
Date: Mon, 23 Dec 2024 02:14:58 +0000
Message-ID: <367486.c2558768098@nixpkgs.nixlore.dev>
In-Reply-To: <367486@nixpkgs.nixlore.dev>
References: <367486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/367486#issuecomment-2558768098
X-GitHub-Login: gytis-ivaskevicius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am supposedly a maintainer, whoever is going to fix this issue please while you are at it remove me from maintainers. I haven't used intellij in years

Ideas for fixing this issue:
- Has intellij been recently updated? If so - check github for any required compilation changes
- I don't remember how its built, but it probably has a lockfile with dependencies, maybe it has not been updated?
- Has Java version changed? It has issues with loading classes, so maybe its incompatible 
- When in doubt - `git bisect` is your friend

@Sirius902 not sure how active you are in Nix community, but if you are new - I think this should be a great first issue for you to resolve :)
