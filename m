From: "tr3foil" <tr3foil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking: implementation of RFC 0146 meta.categories
Date: Fri, 28 Aug 2026 00:48:09 +0000
Message-ID: <360727.c5446978551@nixpkgs.nixlore.dev>
In-Reply-To: <360727@nixpkgs.nixlore.dev>
References: <360727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/360727#issuecomment-5446978551
X-GitHub-Login: tr3foil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

5 min initial implementation of the `meta.categories` interface: https://github.com/tr3foil/nixpkgs/tree/categories

I wanted to run the checks, but `nix-build ci -A eval.baseline` immediately used all my memory and swap... I'll have to figure out how to run the hydra eval checks on individual packages. I use a very test heavy workflow, I need to know if I'm doing it right at every step!
