From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] postgresqlPackages.pljava:init at version 1.6.7
Date: Mon, 04 Nov 2024 18:56:42 +0000
Message-ID: <353530.r2413848441@nixpkgs.nixlore.dev>
In-Reply-To: <353530@nixpkgs.nixlore.dev>
References: <353530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353530#pullrequestreview-2413848441
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

If you're just adding the package - why not add it already formatted? No need for a second nixfmt commit, right?

Also the commit message should be `postgresqlPackages.pljava: init at 1.6.7`.

Also note that the latest version upstream is 1.6.8, let's do that instead?
