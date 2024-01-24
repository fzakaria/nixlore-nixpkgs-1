From: "bcdarwin" <bcdarwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] f3d: 2.2.1 -> 2.3.0, unbreak
Date: Wed, 24 Jan 2024 18:29:51 +0000
Message-ID: <283052.c1908698301@nixpkgs.nixlore.dev>
In-Reply-To: <283052@nixpkgs.nixlore.dev>
References: <283052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283052#issuecomment-1908698301
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@pbsds - do you think we should switch this PR to use `autopatchelfhook` as suggested by @pca006132? It seems like the patch will not be merged since upstream may do some slightly better refactoring to avoid breaking the Python API which we might also want to add in future.
