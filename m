From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python313Packages.pyliblo: switch to pyliblo3 fork
Date: Sun, 22 Jun 2025 18:07:07 +0000
Message-ID: <418925.r2948264634@nixpkgs.nixlore.dev>
In-Reply-To: <418925@nixpkgs.nixlore.dev>
References: <418925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418925#pullrequestreview-2948264634
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please make this separate commits:
* add pyliblo3
* use pyliblo3 in carla
* use pyliblo3 in raysession
* drop pyliblo and add a throw in `python-aliases.nix` pointing to pyliblo
