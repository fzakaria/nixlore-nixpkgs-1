From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] navidrome: introduce plugin infrastructure
Date: Wed, 20 May 2026 20:57:26 +0000
Message-ID: <424464.c4502574865@nixpkgs.nixlore.dev>
In-Reply-To: <424464@nixpkgs.nixlore.dev>
References: <424464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424464#issuecomment-4502574865
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>  but NixOS service now requires either enabling it manually, or using services.navidrome.plugins.

I'm asking if there is a problem in migrating existing plugins to `services.navidrome.plugins`. We are declarative distro above all, so I would hope everyone appreciates the direction of this change.

No hard opinion, if you want, you can loosen that stance.
