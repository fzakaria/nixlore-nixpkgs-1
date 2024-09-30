From: "iFreilicht" <iFreilicht@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nvd: 0.2.3 -> 0.2.4, switch source repository to Sourcehut
Date: Mon, 30 Sep 2024 08:32:22 +0000
Message-ID: <345403.r2336755450@nixpkgs.nixlore.dev>
In-Reply-To: <345403@nixpkgs.nixlore.dev>
References: <345403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345403#pullrequestreview-2336755450
X-GitHub-Login: iFreilicht
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Tested on aarch64_darwin with `nix-shell -p nixpkgs-review --run "nixpkgs-review pr 345403"`. All new features work as intended, dependency nh builds fine as well (though the part of nh that uses nvd is not useful on macOS).

Reviewed-by: iFreilicht <iFreilicht@users.noreply.github.com>
