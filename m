From: "nicoonoclaste" <nicoonoclaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] infisical: set official infisical team as maintainers
Date: Mon, 06 May 2024 09:14:04 +0000
Message-ID: <305931.c2095525949@nixpkgs.nixlore.dev>
In-Reply-To: <305931@nixpkgs.nixlore.dev>
References: <305931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305931#issuecomment-2095525949
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Like we don't want our customers to ping a person who has no direct relation.

In most cases, a drv's maintainers aren't its upstream maintainers anyhow, so there shouldn't be any expectation from nixpkgs users that `infisical.meta.maintainers` contains infisical staff: this is only a point of contact for packaging issues (like when someone changes a package and ofborg requests reviews from its maintainers)
