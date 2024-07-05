From: "DamienCassou" <DamienCassou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] typescript-language-server: use fetchYarnDeps
Date: Fri, 05 Jul 2024 07:59:20 +0000
Message-ID: <291918.c2210389825@nixpkgs.nixlore.dev>
In-Reply-To: <291918@nixpkgs.nixlore.dev>
References: <291918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291918#issuecomment-2210389825
X-GitHub-Login: DamienCassou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I rebased the PR, fixed the conflicts, added myself as maintainer, and added `fixup-yarn-lock` as dependency (it was used in `configurePhase` without being imported).
