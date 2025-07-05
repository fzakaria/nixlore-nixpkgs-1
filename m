From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixpkgs-review: suffix PATH rather than prefix
Date: Sat, 05 Jul 2025 11:24:12 +0000
Message-ID: <370022.c3038792090@nixpkgs.nixlore.dev>
In-Reply-To: <370022@nixpkgs.nixlore.dev>
References: <370022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370022#issuecomment-3038792090
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Related: https://github.com/NixOS/nixpkgs/pull/420974
nix 2.3 might not have that long to live, at which point that consideration becomes obsolete.
It might also make sense to set PATH in an explicit (seperate) wrapper, that way the package rebuild doesn't compile *anything* (even if it is fast).
