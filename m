From: "baloo" <baloo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ruff: move to buildPythonPackage
Date: Wed, 23 Oct 2024 15:44:00 +0000
Message-ID: <350654.c2432682016@nixpkgs.nixlore.dev>
In-Reply-To: <350654@nixpkgs.nixlore.dev>
References: <350654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350654#issuecomment-2432682016
X-GitHub-Login: baloo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > 
> 
> they actually use ruff in runtime https://github.com/openapi-generators/openapi-python-client/blob/a0b1bb769bcf0add70fc83cc8933f904ca155175/openapi_python_client/config.py#L94 but the usage is quite basic probably worth relax version pin anyway

I don't disagree with that, can we take that discussion in the other PR?
