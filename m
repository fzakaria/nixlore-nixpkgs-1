From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openal-soft: 1.24.2 -> 1.24.3, modernize
Date: Mon, 02 Jun 2025 15:34:59 +0000
Message-ID: <413216.r2888973863@nixpkgs.nixlore.dev>
In-Reply-To: <413216@nixpkgs.nixlore.dev>
References: <413216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413216#pullrequestreview-2888973863
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I tried to dig into the cross-compilation stuff. Build has 60 jobs to go for aarch64-multiplatform. 32bit arm (armv7l-hf-multiplatform) has dependency failures.
I also tried `pkgsMusl`, but that has 1k builds to do, so i canceled that. `pkgsLLVM` also has a dep failure.
I did build the package (and passthru tests) on `x86_64-linux` and `aarch64-darwin`, that both worked.
Nix changes look good to me.

Reviewed-by: GrimmTheShrimp <GrimmTheShrimp@users.noreply.github.com>
