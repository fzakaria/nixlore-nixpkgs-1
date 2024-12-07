From: "Luflosi" <Luflosi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] satellite: 0.5.0 -> 0.9.0
Date: Sat, 07 Dec 2024 13:40:44 +0000
Message-ID: <362423.r2486504407@nixpkgs.nixlore.dev>
In-Reply-To: <362423@nixpkgs.nixlore.dev>
References: <362423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362423#pullrequestreview-2486504407
X-GitHub-Login: Luflosi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Compiles and launches on my PinePhone (haven't tested the actual functionality yet). Cross compilation also works.

As a non-blocking nit-pick, I would prefer it if the formatting, stuff like `propagatedBuildInputs` -> `dependencies` and`with lib;` refactoring would be in a commit separate from the actual update but that's just my opinion.

If you care about this package, you may also want to add yourself as a maintainer 😉.

Reviewed-by: Luflosi <Luflosi@users.noreply.github.com>
