From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hamrs-pro: 2.33.0 -> 2.37.1
Date: Sun, 11 May 2025 21:09:06 +0000
Message-ID: <402860.c2870198816@nixpkgs.nixlore.dev>
In-Reply-To: <402860@nixpkgs.nixlore.dev>
References: <402860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402860#issuecomment-2870198816
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don't think the build failed

An empty nixpkgs-review result isn't definitive so I double-checked. I ran `NIXPKGS_ALLOW_UNFREE=1 nix-build -A hamrs-pro -vv` and the last lines of the build (before it failed) said that patchelf couldn't be found.

EDIT: Hmmm, I can't reproduce that result now. I'll go ahead and approve and we can both keep an eye on Hydra.
