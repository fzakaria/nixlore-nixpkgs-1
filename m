From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: fix pg_config / postgresql headers moved to dev output
Date: Sat, 24 Aug 2024 13:45:02 +0000
Message-ID: <336994.c2308400515@nixpkgs.nixlore.dev>
In-Reply-To: <336994@nixpkgs.nixlore.dev>
References: <336994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336994#issuecomment-2308400515
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Latest force push changed `exim`, which needs to be built with `exim.override { enablePgSQL = true; }` to actually test the change. Confirmed that passing the include folder is not needed anymore, the build passes without as well.
