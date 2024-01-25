From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] python311Packages.msgraph-core: 0.2.2 -> 1.0.0
Date: Thu, 25 Jan 2024 14:51:28 +0000
Message-ID: <283337.c1910366078@nixpkgs.nixlore.dev>
In-Reply-To: <283337@nixpkgs.nixlore.dev>
References: <283337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283337#issuecomment-1910366078
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'd prefer parsedmarc being built by `nixpkgs-review` to catch future regressions

Parsedmarc will be built if it is changed at all. This PR doesn't change the derivation `pkgs.parsedmarc` is instantiated into.
