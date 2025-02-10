From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] diffoscope: 287 -> 288
Date: Mon, 10 Feb 2025 21:11:11 +0000
Message-ID: <380217.c2649249209@nixpkgs.nixlore.dev>
In-Reply-To: <380217@nixpkgs.nixlore.dev>
References: <380217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380217#issuecomment-2649249209
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The test is broken since a week https://hydra.nixos.org/build/287576616

Bisect says it failed with this update https://salsa.debian.org/reproducible-builds/diffoscope/-/compare/285...286
```
 ➜ git bisect bad
b47982cc709c1da6900926c7bb1518175503f430 is the first bad commit
commit b47982cc709c1da6900926c7bb1518175503f430 (HEAD, refs/bisect/bad)
Author: Sergei Trofimovich <slyich@gmail.com>
Date:   Fri Jan 24 22:21:22 2025 +0000

    diffoscope: 285 -> 287

    Changes:
    - https://diffoscope.org/news/diffoscope-286-released/
    - https://diffoscope.org/news/diffoscope-287-released/

 pkgs/tools/misc/diffoscope/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)
```
