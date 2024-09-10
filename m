From: "mattpolzin" <mattpolzin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buf: 1.38.0 -> 1.40.1
Date: Tue, 10 Sep 2024 02:35:06 +0000
Message-ID: <338696.c2339491663@nixpkgs.nixlore.dev>
In-Reply-To: <338696@nixpkgs.nixlore.dev>
References: <338696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338696#issuecomment-2339491663
X-GitHub-Login: mattpolzin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 338696` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages failed to build:

- discourse
- discourseAllPlugins

  16 packages built:

- buf
- dart-sass
- dart-sass.pubcache
- gitlab
- gitlab-ee
- ignite-cli
- jekyll
- jsonnet
- jsonnet.doc
- quarto
- quartoMinimal
- rstudio
- rstudio-server
- rstudioServerWrapper
- rstudioWrapper
- shopware-cli

The two failing packages are also failing in latest trunk builds: https://hydra.nixos.org/eval/1808751?filter=discourse&compare=1808745&full=#tabs-aborted
