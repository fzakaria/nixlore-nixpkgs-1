From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] plover: unbork and move to by-name
Date: Wed, 30 Jul 2025 16:14:36 +0000
Message-ID: <419593.rc2243203359@nixpkgs.nixlore.dev>
In-Reply-To: <419593.rc2241030643@nixpkgs.nixlore.dev>
References: <419593@nixpkgs.nixlore.dev> <419593.rc2241030643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419593#discussion_r2243203359
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/plover-stroke/default.nix b/pkgs/development/python-modules/plover-stroke/default.nix

Not really; both are immediately used in 797e1001901c063126347360de97891b178569ea, so despite the fact that 797e1001901c063126347360de97891b178569ea is a logical change distinct from the package additions, it can't be merged independently of them, which makes the PR impossible to subdivide (in fact, every change that's requested right now results in 2-4 merge conflicts I have to resolve).
