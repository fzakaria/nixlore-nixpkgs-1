From: "PatrickDaG" <PatrickDaG@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firefly-iii: Streamlined Derivation
Date: Tue, 25 Jun 2024 20:04:47 +0000
Message-ID: <322199.r2139721396@nixpkgs.nixlore.dev>
In-Reply-To: <322199@nixpkgs.nixlore.dev>
References: <322199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322199#pullrequestreview-2139721396
X-GitHub-Login: PatrickDaG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Looks great. Interestingly I've never noticed the missing files. I'm not sure if I was lucky or they're not needed but since the upstream packaged version also include them I'm in support of making sure they're added, to prevent unexpected breakage.

Something else I've noticed while comparing is that this package currently does not include translations, as they are downloaded by the GitHub release workflow upstream from Crowdin. I'm not sure if that would be possible for us or if there is anyway to get them, but I've also not really looked into it, so take this as just an observation.

Reviewed-by: PatrickDaG <PatrickDaG@users.noreply.github.com>
