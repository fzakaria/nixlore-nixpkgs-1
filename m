From: "crftbt" <crftbt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pmbootstrap: switch to pyproject
Date: Mon, 20 May 2024 19:06:55 +0000
Message-ID: <312969.c2121037298@nixpkgs.nixlore.dev>
In-Reply-To: <312969@nixpkgs.nixlore.dev>
References: <312969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312969#issuecomment-2121037298
X-GitHub-Login: crftbt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> as of 2.3.0
> 
> > We've migrated from setup.py to pyproject.toml. If you're packaging
> > pmbootstrap, you may have to adjust the build recipe.
> 
> builds are failing due to this

Additional commit submitted to enable pyproject and setuptools.
