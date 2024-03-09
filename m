From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [23.11] Fix eval error in haskellPackages.hercules-ci-agent
Date: Sat, 09 Mar 2024 20:16:52 +0000
Message-ID: <294212.c1986966369@nixpkgs.nixlore.dev>
In-Reply-To: <294212@nixpkgs.nixlore.dev>
References: <294212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294212#issuecomment-1986966369
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This was not at all a fix. That override was there for a reason and now although it evals the override doesn't do the valuable thing it's supposed to do. So now the package simply fails to build instead and the major effect it has is that cachix can't be built.
