From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [staging-next] libapparmor: fix static
Date: Sun, 27 Apr 2025 19:10:13 +0000
Message-ID: <402344.r2797719344@nixpkgs.nixlore.dev>
In-Reply-To: <402344@nixpkgs.nixlore.dev>
References: <402344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402344#pullrequestreview-2797719344
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Makes sense! I didn't consider `pkgsStatic`during the rewrite, and this is technically diverging from the [original implementation](https://github.com/NixOS/nixpkgs/blob/f771eb401a46846c1aebd20552521b233dd7e18b/pkgs/os-specific/linux/apparmor/default.nix#L112-L167)

While your argument is valid, this should ideally not break the parser on `pkgsStatic`, building now.
