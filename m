From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.derivations: avoid common double-warn with warnOnInstantiate
Date: Sat, 07 Jun 2025 05:54:05 +0000
Message-ID: <414606.c2951905070@nixpkgs.nixlore.dev>
In-Reply-To: <414606@nixpkgs.nixlore.dev>
References: <414606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414606#issuecomment-2951905070
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I also want to exclude `.system` to make `nix-env ... -qaP` go from 3 to 1 warnings per package with `warnOnInstantiate`, but I need some consensus before adding it to the proposed patch
