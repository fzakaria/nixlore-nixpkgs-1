From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.buildPythonPackage: default enabledTestPaths = [ "." ]
Date: Sun, 03 Aug 2025 15:35:07 +0000
Message-ID: <425191.c3148499965@nixpkgs.nixlore.dev>
In-Reply-To: <425191@nixpkgs.nixlore.dev>
References: <425191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425191#issuecomment-3148499965
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Should we backport the backward-compatible part of this change, and enforce the new rule in a separate commit?

Is there a backwards-compatible part of this change at all? Not having a default causes a certain behavior when overriding, and this behavior is changed now.

Personally, I'd be more concerned about that default-value-change than a change about disallowing null. Thus, I think we can either backport both or none of these. I don't think we necessarily need to split them into separate commits.
