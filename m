From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: tandoor-recipes: Import error when running manage.py
Date: Wed, 14 Feb 2024 04:55:06 +0000
Message-ID: <287956.c1943081359@nixpkgs.nixlore.dev>
In-Reply-To: <287956@nixpkgs.nixlore.dev>
References: <287956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/287956#issuecomment-1943081359
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> You should not use `manage.py` but the wrapper that is installed by the module at `/var/lib/tandoor-recipes/tandoor-recipes-manage`.

Wouldn't it be preferable to wrap `manage.py` in place? That way everything works the way the upstream docs say they should.
