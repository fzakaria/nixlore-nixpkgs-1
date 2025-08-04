From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/postgresql: implement auto-restart & rework dependencies of postgresql.target
Date: Mon, 04 Aug 2025 14:00:59 +0000
Message-ID: <424625.c3150844939@nixpkgs.nixlore.dev>
In-Reply-To: <424625@nixpkgs.nixlore.dev>
References: <424625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424625#issuecomment-3150844939
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Now that I'm writing it up... the relationship between `postgresql.target` and `postgresql-setup.service` seems to have changed from `bindsTo` -> `requires` only - but no corresponding change for `postgresql-setup.service` like for `postgresql.service`. Is that intended?

Could you clarify this? Did you test / make sure that `postgresql-setup.service` still works as expected in all cases?
