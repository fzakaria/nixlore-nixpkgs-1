From: "humemm" <humemm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] playwright: package with buildNpmPackage
Date: Thu, 05 Sep 2024 21:55:28 +0000
Message-ID: <302759.c2332691542@nixpkgs.nixlore.dev>
In-Reply-To: <302759@nixpkgs.nixlore.dev>
References: <302759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302759#issuecomment-2332691542
X-GitHub-Login: humemm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@kalekseev 

> > maybe in the future we should add a simple test that runs `playwright --version` after build.
> 
> this is python package not playwright itself so `playwright --version` won't catch this, I'll create PR with fix in a couple of hours

Not sure what you're referring to. The error above was triggered by simply doing ```playwright --version```. This "python" package also exposes the playwright executable/cli when installed.
