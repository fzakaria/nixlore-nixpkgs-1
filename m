From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] [25.05] z3: build with cmake, 4.15.0 -> 4.15.1
Date: Wed, 18 Jun 2025 16:19:52 +0000
Message-ID: <417755.c2984899459@nixpkgs.nixlore.dev>
In-Reply-To: <417755@nixpkgs.nixlore.dev>
References: <417755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417755#issuecomment-2984899459
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There is still some restructuring in the outputs (specifically, the java output actually being in $java, not $lib). But that should be fine tbh. Indeed i wanted to keep the override interface mostly stable, and then add a `.override { useCmakeBuild = true; }` for the prusa slicer backport.

Numinits take was https://github.com/NixOS/nixpkgs/pull/415966#issuecomment-2973516587, but an explicit approval would still be good.
