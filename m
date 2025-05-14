From: "GGG-KILLER" <GGG-KILLER@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libxml2: 2.13.8 -> 2.14.3
Date: Wed, 14 May 2025 22:31:50 +0000
Message-ID: <396195.c2881740146@nixpkgs.nixlore.dev>
In-Reply-To: <396195@nixpkgs.nixlore.dev>
References: <396195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396195#issuecomment-2881740146
X-GitHub-Login: GGG-KILLER
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> That is unfortunately not feasible since security vulnerabilities are regularly discovered in libxml2. So even if we kept an older version, it would be shortly marked as insecure.

I see, that's very unfortunate indeed. Guess there's no choice.

> Do you think upstream would be willing to update to a newer version?

I'll open an issue in their repo referencing this PR, but in the meantime, I think I'll let autoPatchelf ignore that dependency and have this specific feature be broken, since it seems to be only related to code coverage and not other more critical features.
