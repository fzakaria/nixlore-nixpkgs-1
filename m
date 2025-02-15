From: "randormi" <randormi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vintagestory: 1.20.3 -> 1.20.4
Date: Sat, 15 Feb 2025 03:27:10 +0000
Message-ID: <382203.r2619278851@nixpkgs.nixlore.dev>
In-Reply-To: <382203@nixpkgs.nixlore.dev>
References: <382203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382203#pullrequestreview-2619278851
X-GitHub-Login: randormi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you for the PR.

Builds and runs using `NIXPKGS_ALLOW_UNFREE=1 NIXPKGS_ALLOW_INSECURE=1 nix-build -A vintagestory`

For reference as I see it's your first contribution in this repository, PRs for package updates follow a naming convention as follows: `pkgname: old version -> new version` 

In this case, `vintagestory: 1.20.3 -> 1.20.4`

Commit messages follow a similar convention. `pkgname: change made`

Hope that helps.
