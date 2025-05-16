From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.migrant-{core,sqlite-simple,hdbc,postgresql-simple}: unbreak
Date: Fri, 16 May 2025 13:26:34 +0000
Message-ID: <407430.c2886725561@nixpkgs.nixlore.dev>
In-Reply-To: <407430@nixpkgs.nixlore.dev>
References: <407430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407430#issuecomment-2886725561
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Looks like postgresqlTestHook provides a single database which it expects the tests to use, whereas migrant-postgresql-simple itself tries to create a new database (with a random name) for each test case in the suite. I don't think it is feasible to patch this on the Nix side here, and for the sake of unbreaking the package I propose dontChecking it. Sounds good?

cc @wolfgangwalther
