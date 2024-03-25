From: "sheepforce" <sheepforce@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] haskellPackages: update stackage and hackage
Date: Mon, 25 Mar 2024 12:38:42 +0000
Message-ID: <296524.c2017911126@nixpkgs.nixlore.dev>
In-Reply-To: <296524@nixpkgs.nixlore.dev>
References: <296524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296524#issuecomment-2017911126
X-GitHub-Login: sheepforce
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think the [cpython failure on ARM](https://hydra.nixos.org/build/253695083/nixlog/1) has no trivial fix, c2hs chokes on a glibc header. Can I mark the package broken just on ARM by `markBroken` in `configuration-arm.nix` or is there another preferred way?
