From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] blender: use correct Python version
Date: Tue, 19 Aug 2025 07:22:58 +0000
Message-ID: <326044.c3199543871@nixpkgs.nixlore.dev>
In-Reply-To: <326044@nixpkgs.nixlore.dev>
References: <326044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326044#issuecomment-3199543871
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On current [staging-next](https://github.com/NixOS/nixpkgs/pull/432489), blender is failing because numpy and openusd finally broke on python 3.11 (https://hydra.nixos.org/build/305105699). I can't see where upstream defines the recommended python version and had hoped it were linked here (it is not).

Maybe we should consider bumping to 3.12 despite upstream? Alternatively someone will have to fix numpy/openusd on py 3.11.
