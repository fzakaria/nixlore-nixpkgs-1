From: "tebriel" <tebriel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] navidrome: introduce plugin infrastructure
Date: Thu, 21 May 2026 01:50:21 +0000
Message-ID: <424464.c4504065299@nixpkgs.nixlore.dev>
In-Reply-To: <424464@nixpkgs.nixlore.dev>
References: <424464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424464#issuecomment-4504065299
X-GitHub-Login: tebriel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > but NixOS service now requires either enabling it manually, or using services.navidrome.plugins.
> 
> I'm asking if there is a problem in migrating existing plugins to `services.navidrome.plugins`. We are declarative distro above all, so I would hope everyone appreciates the direction of this change.


I think this is the right design and I don’t expect people will need to do much if they were already bundling their plugins. I feel confident in the design we landed on!
