From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pyasynchat: fix build on sandboxed Darwin
Date: Sat, 05 Jul 2025 10:33:42 +0000
Message-ID: <380538.c3038722447@nixpkgs.nixlore.dev>
In-Reply-To: <380538@nixpkgs.nixlore.dev>
References: <380538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380538#issuecomment-3038722447
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks reasonable, but please change the target branch to `staging`, because of the number of rebuilds.

See https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#rebasing-between-branches-ie-from-master-to-staging.
