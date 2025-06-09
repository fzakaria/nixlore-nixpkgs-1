From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] postgresql.withPackages.pg_config: fix paths
Date: Mon, 09 Jun 2025 18:58:01 +0000
Message-ID: <407920.c2956671055@nixpkgs.nixlore.dev>
In-Reply-To: <407920@nixpkgs.nixlore.dev>
References: <407920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407920#issuecomment-2956671055
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> feel free to apply my suggestion if you agree and merge.

Before we can merge, we'll need to figure out the build failure in https://github.com/NixOS/nixpkgs/pull/407920#issuecomment-2953798623, because even with the `pathsToLink`, this PR still breaks omnigres on darwin.
