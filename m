From: "turboMaCk" <turboMaCk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] elmPackages.elm-land: init at 0.19.4
Date: Mon, 20 Nov 2023 17:40:28 +0000
Message-ID: <267725.c1819526570@nixpkgs.nixlore.dev>
In-Reply-To: <267725@nixpkgs.nixlore.dev>
References: <267725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267725#issuecomment-1819526570
X-GitHub-Login: turboMaCk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's fair. I think this package might work with `buildNpmPacage` out of the box but we would need to try it first. I plan to eventually port everything but I need to find time to find suitable solution to problematic parts first so it will take some time.

That's being said the advantage of switching to `buildNpmPackage` for `elmPackages` is not that significant because we generally do want to always update existing and our generation script is independent of the one from `nodePackages`. Ideally we also want to maintain this process with `buildNpmPackage` but I don't think it will be possible by design. The only reason for the switch is consistency with changes in `nodePackages`.
