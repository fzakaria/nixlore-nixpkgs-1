From: "das-g" <das-g@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libgeotiff: 1.7.2 -> 1.7.3
Date: Thu, 30 May 2024 14:48:24 +0000
Message-ID: <315042.r2088495970@nixpkgs.nixlore.dev>
In-Reply-To: <315042@nixpkgs.nixlore.dev>
References: <315042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315042#pullrequestreview-2088495970
X-GitHub-Login: das-g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

:+1: change LGTM
:+1: [upstream changes](https://github.com/OSGeo/libgeotiff/compare/1.7.2...1.7.3) LGTM, but probably don't matter for NixPkgs (or this package would be broken until this change is merged)?
:+1: commit LGTM
:heavy_check_mark: built package with `gh pr checkout 315042; nix build -f . libgeotiff`
:shrug: tried to test compilation of all packages that depend on this change using `nix run nixpkgs#nixpkgs-review -- pr 315042`, but that kept getting OOM-killed at some point :disappointed:

:shipit: Ship it!

Reviewed-by: das-g <das-g@users.noreply.github.com>
