From: "autra" <autra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python313Packages.picologging: fix build; python313Packages.psycopg: 3.2.3 -> 3.2.4 ; litestar: build for all python version
Date: Tue, 21 Jan 2025 10:20:32 +0000
Message-ID: <374977.c2604299247@nixpkgs.nixlore.dev>
In-Reply-To: <374977@nixpkgs.nixlore.dev>
References: <374977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374977#issuecomment-2604299247
X-GitHub-Login: autra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Many packages seemed to fail because selenium. Which is update on the python-update branch. Should we target this to 375144? 

Not sure. Usually what I do is rebase my PR onto the PR I need and mark mine as draft until the other is merged, but there may be a betters way. Anyway, you can try rebasing locally and see if you get lucky and the build works 😆 

It's also possible that it is already broken on master (not everybody runs `nixpkgs-review`) and that the patch update won't fix it. 

If the breakage is not directly linked to this MR, it's possible to merge it I think.
