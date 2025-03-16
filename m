From: "renesat" <renesat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python312Packages.qpsolvers: 4.4.0 -> 4.5.0
Date: Sun, 16 Mar 2025 12:21:36 +0000
Message-ID: <389112.c2727367039@nixpkgs.nixlore.dev>
In-Reply-To: <389112@nixpkgs.nixlore.dev>
References: <389112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389112#issuecomment-2727367039
X-GitHub-Login: renesat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We also need to add new optional dependency - jaxopt (https://github.com/qpsolvers/qpsolvers/blob/9b42bc7bb5acf83d78785ed1f90897eff507ccbd/pyproject.toml#L41). We already have it in nixpkgs - `python313Packages.jaxopt`. @fabaff Can you do it?
