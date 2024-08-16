From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] python312Packages.twisted: 24.3.0 -> 24.7.0
Date: Fri, 16 Aug 2024 21:55:48 +0000
Message-ID: <335112.c2294363299@nixpkgs.nixlore.dev>
In-Reply-To: <335112@nixpkgs.nixlore.dev>
References: <335112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335112#issuecomment-2294363299
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm aware of the following breakages:

* [x] `python3.pkgs.txtorcon` @jluttine @exarkun https://github.com/meejah/txtorcon/pull/400
* [ ] `home-assistant.python.pkgs.aiolyric` @fabaff https://github.com/home-assistant/core/pull/123424
* [ ] `python3.pkgs.pytest-twisted` https://github.com/pytest-dev/pytest-twisted/issues/183
* [x] `python3.pkgs.daphne` https://github.com/django/daphne/issues/525
