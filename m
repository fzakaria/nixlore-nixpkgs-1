From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.js2py: mark insecure
Date: Sat, 26 Oct 2024 14:53:17 +0000
Message-ID: <348943.c2439608809@nixpkgs.nixlore.dev>
In-Reply-To: <348943@nixpkgs.nixlore.dev>
References: <348943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348943#issuecomment-2439608809
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> 4 packages removed:
> python3.11-django-js-reverse (†0.10.1-b1) python3.11-js2py (†0.74) python3.11-jupysql (†0.10.13) python3.11-tandoor-recipes (†1.5.19)

Please backport the change unbreaking these packages: https://github.com/NixOS/nixpkgs/issues/351433
