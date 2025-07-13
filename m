From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgs/by-name/{u,v,w,x,y,z}*: migrate to pyproject = true
Date: Sun, 13 Jul 2025 15:44:34 +0000
Message-ID: <424841.c3067121416@nixpkgs.nixlore.dev>
In-Reply-To: <424841@nixpkgs.nixlore.dev>
References: <424841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424841#issuecomment-3067121416
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> For the older ones(a,b,c,d,e,f,g,h,i,j,k,l), are you going to do [this](https://github.com/NixOS/nixpkgs/pull/424370#discussion_r2201528574) as well?

Nope.

`format = "pyproject"` is still used in many other places, so only after we reach a consensus on which one we want, should we deal with it.

It will be a 0 rebuild treewide, because the two ways are literally the same. (It uses `format = pyproject` under the hood)
