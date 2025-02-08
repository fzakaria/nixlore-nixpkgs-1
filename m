From: "melvyn2" <melvyn2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.xdis: 6.1.1->6.1.3
Date: Sat, 08 Feb 2025 21:09:32 +0000
Message-ID: <378097.c2645942345@nixpkgs.nixlore.dev>
In-Reply-To: <378097@nixpkgs.nixlore.dev>
References: <378097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378097#issuecomment-2645942345
X-GitHub-Login: melvyn2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

xdis on master was automatically "updated" to 6.1.3 in https://github.com/NixOS/nixpkgs/commit/d6b32c20499f36ff558114d46d33f3c5898f7c10 (as part of #375144), but didn't remove the backport-patches as this PR has, so the builds are broken there too.
So a PR to master is needed to fix this (#380459), and then after one to backport to 24.11.
