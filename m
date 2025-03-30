From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] buildPgrxExtension: restructure with lib.extendMkDerivation
Date: Sun, 30 Mar 2025 20:03:07 +0000
Message-ID: <394089.c2764722336@nixpkgs.nixlore.dev>
In-Reply-To: <394089@nixpkgs.nixlore.dev>
References: <394089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394089#issuecomment-2764722336
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I plan to look at this, but I am not familiar with `lib.extendMkDerivation`, yet. So I will have to look into that first - my plan is, to refactor `postgresqlBuildExtension` to use it as well, and then review here with my gained knowledge. Once I find the time..!
