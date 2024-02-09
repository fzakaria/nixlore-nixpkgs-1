From: "stepbrobd" <stepbrobd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coqPackages.smtcoq: expand to more supported versions
Date: Fri, 09 Feb 2024 22:50:54 +0000
Message-ID: <286807.c1936706904@nixpkgs.nixlore.dev>
In-Reply-To: <286807@nixpkgs.nixlore.dev>
References: <286807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286807#issuecomment-1936706904
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nix build github:siraben/nixpkgs/smtcoq-versions#coqPackages_8_1{3,4,6}.smtcoq` finished on aarch64-darwin without error

Looking good! Is `pkgs/development/coq-modules/smtcoq/minisat-fenv.patch` still needed?
