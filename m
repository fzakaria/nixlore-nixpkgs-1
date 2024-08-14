From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nextcloudPackages.hmr_enabler: init at 0-unstable-2024-08-24
Date: Wed, 14 Aug 2024 16:06:05 +0000
Message-ID: <328634.c2289205952@nixpkgs.nixlore.dev>
In-Reply-To: <328634@nixpkgs.nixlore.dev>
References: <328634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328634#issuecomment-2289205952
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think it makes sense to have this under nextcloudPackages.
But if we want to distinguish between official apps and other stuff, we could put it under `nextcloud29Packages` directly rather than `nextcloud29Packages.apps`.
