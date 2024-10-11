From: "voronind-com" <voronind-com@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/zapret: init
Date: Fri, 11 Oct 2024 10:10:15 +0000
Message-ID: <347805.c2407085756@nixpkgs.nixlore.dev>
In-Reply-To: <347805@nixpkgs.nixlore.dev>
References: <347805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347805#issuecomment-2407085756
X-GitHub-Login: voronind-com
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> В таком случае я не вижу особых преимуществ вашего решения перед https://github.com/aca/zapret-flake.nix или решением nishimara.

Nishimara PR (original) had issues with rebuilding zapret package with configuration changes, which is obviously bad for binary caching reasons. This PR was made as an alternative that doesn't rebuild the package. I actually talked to Nishimara, and we agreed on my implementation + I added him as a maintainer as well. And the flake you provided was not made into PR, so I can't comment on that. On first glance its configuration looks overly complicated.
