From: "mrene" <mrene@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buf: 1.27.0 -> 1.28.1
Date: Sun, 21 Jan 2024 00:19:10 +0000
Message-ID: <282435.c1902458845@nixpkgs.nixlore.dev>
In-Reply-To: <282435@nixpkgs.nixlore.dev>
References: <282435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282435#issuecomment-1902458845
X-GitHub-Login: mrene
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 282435` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages marked as broken and skipped:

- python312Packages.nbdev
- python312Packages.nbdev.dist

  2 packages failed to build:

- discourse
- discourseAllPlugins

  13 packages built:

- buf
- dart-sass
- dart-sass.pubcache
- ignite-cli
- python311Packages.nbdev
- python311Packages.nbdev.dist
- quarto
- quartoMinimal
- rstudio
- rstudio-server
- rstudioServerWrapper
- rstudioWrapper
- shopware-cli

According to hydra, discourse is [already not building](https://hydra.nixos.org/job/nixpkgs/trunk/discourse.x86_64-linux)
