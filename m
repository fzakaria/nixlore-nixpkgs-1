From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zola: 0.18 -> 0.19.1
Date: Sun, 07 Jul 2024 23:01:46 +0000
Message-ID: <325370.c2212606112@nixpkgs.nixlore.dev>
In-Reply-To: <325370@nixpkgs.nixlore.dev>
References: <325370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325370#issuecomment-2212606112
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Show them the log  :)

https://github.com/NixOS/nixpkgs/actions/runs/9830902488/job/27137607321?pr=325370

>
> Run if result/bin/nixpkgs-check-by-name --base "$base" .; then
> pkgs/by-name/zo/zola: File package.nix at line 1 contains the nix search path expression "<nixpkgs>" which may point outside the directory of that package.
> This PR introduces the problems listed above. Please fix them before merging, otherwise the base branch would break.
> To run locally: ./maintainers/scripts/check-by-name.sh master https://github.com/NixOS/nixpkgs.git
> Error: Process completed with exit code 1.
