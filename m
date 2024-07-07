From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python312Packages.pony: fix python3.12 compat, fix flask-mailman, fix flask-security-too
Date: Sun, 07 Jul 2024 07:51:38 +0000
Message-ID: <325181.c2212358950@nixpkgs.nixlore.dev>
In-Reply-To: <325181@nixpkgs.nixlore.dev>
References: <325181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325181#issuecomment-2212358950
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> 3 packages failed to build and are new build failures:
> 
>     * agda-pkg: [plain log](https://termbin.com/zvul)
> 
>     * agda-pkg.dist: [plain log](https://termbin.com/vztb)
> 

Python3.12 related (ModuleNotFoundError: No module named 'distutils')

>     * tribler: log was empty
> 

Probably also Python3.12 related
