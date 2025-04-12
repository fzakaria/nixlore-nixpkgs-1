From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] buildPgrxExtension: restructure with lib.extendMkDerivation
Date: Sat, 12 Apr 2025 19:15:18 +0000
Message-ID: <394089.r2762237653@nixpkgs.nixlore.dev>
In-Reply-To: <394089@nixpkgs.nixlore.dev>
References: <394089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394089#pullrequestreview-2762237653
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Let's refactor the remaining 3-4 pgrx packages to use finalAttrs, too - shouldn't be too much effort.

In #398194, I refactored all those with `postgresqlBuildExtension`, combined with this we'd have all of them :)
