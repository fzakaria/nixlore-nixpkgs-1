From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.djangorestframework-stubs: build against setuptools >= 79.0.0
Date: Sun, 22 Jun 2025 17:59:52 +0000
Message-ID: <418992.r2948263847@nixpkgs.nixlore.dev>
In-Reply-To: <418992@nixpkgs.nixlore.dev>
References: <418992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418992#pullrequestreview-2948263847
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can we ask upstream to remove the restriction from `pyproject.toml`? They restrict the version they install in their CI separately.

Also, adding `includes = [ "pyproject.toml" ]` makes it less likely the patch will fail to apply in the future.
