From: "eveeifyeve" <eveeifyeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zen-browser: init at 1.23.4b
Date: Wed, 01 Jan 2025 07:26:38 +0000
Message-ID: <363992.c2566887637@nixpkgs.nixlore.dev>
In-Reply-To: <363992@nixpkgs.nixlore.dev>
References: <363992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363992#issuecomment-2566887637
X-GitHub-Login: eveeifyeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What do the `.patch` files do?

They are just code that applies in the `PatchPhase` which is useful for nix as some programs use stuff that nix does already but in the case for `buildMozillaMach` you would need to apply the patches that they already apply already. But you can read more about how patching works through the [git reference manual](https://git-scm.com/docs/git-apply).
