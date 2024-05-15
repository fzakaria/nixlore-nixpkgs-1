From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] luajitPackages.sofa: init at 2024-04-30
Date: Wed, 15 May 2024 17:02:58 +0000
Message-ID: <308073.c2113041772@nixpkgs.nixlore.dev>
In-Reply-To: <308073@nixpkgs.nixlore.dev>
References: <308073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308073#issuecomment-2113041772
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

some feedback if you are interested (on the program, not the PR):
`configuation not found` <- typo `configuRation`. Also it could show the potential paths because I couldn't find in README where to put the files (neither does `sofa --help`).

 `strace` showed me it was `~/.config/sofa/config.yaml`. so i copy/pasted your config and it ran. Looks interesting.
 `sofa --help` shows completion is available. Do you want to add it to the PR ? you can do like "busted" does in  pkgs/development/lua-modules/overrides.nix .
