From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sparrow: add arch64-linux support
Date: Thu, 17 Jul 2025 19:39:05 +0000
Message-ID: <422060.c3085256946@nixpkgs.nixlore.dev>
In-Reply-To: <422060@nixpkgs.nixlore.dev>
References: <422060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422060#issuecomment-3085256946
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Auto-update doesn't work for this package

Could you please add the `# nixpkgs-update: no auto update` comment somewhere, for example above the version, making sure that r-ryantm doesn't even *try* to update? This would at least prevent half-baked PRs that didn't update all the hashes.

> In regards to testing

I specifically meant the testing of the update script.
