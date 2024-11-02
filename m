From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] postgresql: improve passthru.tests
Date: Sat, 02 Nov 2024 10:29:33 +0000
Message-ID: <352966.c2452947330@nixpkgs.nixlore.dev>
In-Reply-To: <352966@nixpkgs.nixlore.dev>
References: <352966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352966#issuecomment-2452947330
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

And while we're considering test coverage: We currently have an option `pythonSupport ? false`, which I think is never tested either. There are more features for which we could add flags, too (see e.g. #218934). However, we'd need to make sure to actually test those, too.

Is there a specific reason for `pythonSupport` defaulting to false btw? It seems to me that we should enable features whenever possible in principle - giving us better test coverage - and then have users disable features they don't need. WDYT?
