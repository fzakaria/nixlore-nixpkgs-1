From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: add knownVulnerabilities to old libxml2
Date: Mon, 30 Jun 2025 13:06:24 +0000
Message-ID: <421204.r2971159261@nixpkgs.nixlore.dev>
In-Reply-To: <421204@nixpkgs.nixlore.dev>
References: <421204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421204#pullrequestreview-2971159261
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Instead of replicating this in various places, it'd be easier to maintain with a conditional on the version in the libxml2 package's meta section itself.

It also makes it harder to opt out of it (accidentally or intentionally).
