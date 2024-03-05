From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] {citra,yuzuPackages}: remove package
Date: Tue, 05 Mar 2024 11:37:37 +0000
Message-ID: <293312.c1978561233@nixpkgs.nixlore.dev>
In-Reply-To: <293312@nixpkgs.nixlore.dev>
References: <293312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293312#issuecomment-1978561233
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Right now our expression does compile nothing. Waiting for an "oficial fork" does not make much sense.
> 
> On the other hand, there are copies of it floating around the forges currently.

AFAIK, Hydra caches forever and a `src` is also a derivation, so we do have a copy and this will work essentially forever.
