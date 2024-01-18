From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.deal-solver: fix issue with pyton-runtime-deps-check
Date: Thu, 18 Jan 2024 08:09:48 +0000
Message-ID: <281578.c1897990349@nixpkgs.nixlore.dev>
In-Reply-To: <281578@nixpkgs.nixlore.dev>
References: <281578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281578#issuecomment-1897990349
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ofborg build python311Packages.deal-solver python311Packages.deal-solver.passthru.tests python312Packages.deal-solver python312Packages.deal-solver.passthru.tests
