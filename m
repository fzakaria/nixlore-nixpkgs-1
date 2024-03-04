From: "funkeleinhorn" <funkeleinhorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ruff: 0.2.2 -> 0.3.0
Date: Mon, 04 Mar 2024 16:07:34 +0000
Message-ID: <292359.c1976931093@nixpkgs.nixlore.dev>
In-Reply-To: <292359@nixpkgs.nixlore.dev>
References: <292359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292359#issuecomment-1976931093
X-GitHub-Login: funkeleinhorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I created a PR to fix python312Packages.xsdata dependecies preventing it from building #293284 and created another PR to fix python312Packages.pytest-examples #293285. Both where tested against the current master and this PRs HEAD. I think this PR should be ready to go as the not building packets are unrelated. Please review.
