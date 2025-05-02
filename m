From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] workflows/labels: skip for staging-next / haskell-updates / python-updates
Date: Fri, 02 May 2025 13:42:42 +0000
Message-ID: <402332.c2847245151@nixpkgs.nixlore.dev>
In-Reply-To: <402332@nixpkgs.nixlore.dev>
References: <402332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402332#issuecomment-2847245151
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This means we loose the python label on python-updates and the haskell one on haskell-updates, though? We should probably figure out whether we can preserve them.

Makes sense. Maybe we can add a "staging" label as well, which can be used to find staging-next / staging-xx.yy-next PRs quickly. Using `head:staging-next` isn't exact unfortunately, because it will match the fork's branch names, too.
