From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python312Packages.{webassets, flask-assets}: remove nose; modernize
Date: Tue, 15 Oct 2024 00:35:27 +0000
Message-ID: <348621.r2367887315@nixpkgs.nixlore.dev>
In-Reply-To: <348621@nixpkgs.nixlore.dev>
References: <348621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348621#pullrequestreview-2367887315
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM, thank you!

It’s a shame to have to carry a patch like this around but there’s not much we can do when upstream hasn’t properly finished the migration and it’s too widely depended upon to drop. (And anyway, that’s inherited from the previous PR.)

We’re almost at the finish line!

Result of `nixpkgs-review pr 348621` run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- powerdns-admin

  14 packages built:

- pyload-ng
- pyload-ng.dist
- python311Packages.dukpy
- python311Packages.dukpy.dist
- python311Packages.flask-assets
- python311Packages.flask-assets.dist
- python311Packages.webassets
- python311Packages.webassets.dist
- python312Packages.dukpy
- python312Packages.dukpy.dist
- python312Packages.flask-assets
- python312Packages.flask-assets.dist
- python312Packages.webassets
- python312Packages.webassets.dist

Reviewed-by: emilazy <emilazy@users.noreply.github.com>
