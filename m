From: "phaer" <phaer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] etebase: fix runtime crash due to wrong pydantic..
Date: Wed, 24 Jan 2024 14:08:55 +0000
Message-ID: <283319.c1908196299@nixpkgs.nixlore.dev>
In-Reply-To: <283319@nixpkgs.nixlore.dev>
References: <283319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283319#issuecomment-1908196299
X-GitHub-Login: phaer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@felschr Ideally, we could merge the package options soon, even if the rest of the changes require discussion. As it's currently broken and calendar sync can be quite critical, some users - like myself -  can't really upgrade since the last pyton-update.

With a package option one gains the capability to patch that single package without needing to vendor the whole module.
