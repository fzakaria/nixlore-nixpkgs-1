From: "katexochen" <katexochen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] azure-cli-extensions.rdbms-connect: init at 1.0.6
Date: Sun, 16 Jun 2024 13:03:33 +0000
Message-ID: <317841.c2171580542@nixpkgs.nixlore.dev>
In-Reply-To: <317841@nixpkgs.nixlore.dev>
References: <317841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317841#issuecomment-2171580542
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Why the reformatting?
> 
> [Was told in a different PR](https://github.com/NixOS/nixpkgs/pull/316730#pullrequestreview-2092616402) that `nixpkgs` is in the process of adapting a new linting style.
> 
> Hence I did a reformat beforehand for any file I touched. But, if there are efforts to reformat at once, I can also drop the commit.
> 
> Still new to `nixpkgs` and getting used to its customs.

Such efforts with huge impact are always a bit of pain in nixpkgs. I asked the formatting team before but couldn't get a clear answer to whether individual packages should be formatted or not. I think many maintainers heard of the upcoming change an are just impatient. Thing is reformatting leads to merge conflicts with other PRs.
