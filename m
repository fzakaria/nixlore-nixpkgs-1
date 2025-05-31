From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [25.05] haskellPackages.selda-sqlite: unbreak
Date: Sat, 31 May 2025 10:10:29 +0000
Message-ID: <412515.c2924856176@nixpkgs.nixlore.dev>
In-Reply-To: <412515@nixpkgs.nixlore.dev>
References: <412515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412515#issuecomment-2924856176
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, if you want to have `selda-json` working on release-25.05, you can't do that via backport - because it already works on master. So the only place to fix it, if you need it, is here, or in a different PR targeting stable directly.
