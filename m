From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: remove `with lib` usage affecting changelog version
Date: Sun, 01 Jun 2025 17:03:34 +0000
Message-ID: <412535.r2885846288@nixpkgs.nixlore.dev>
In-Reply-To: <412535@nixpkgs.nixlore.dev>
References: <412535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412535#pullrequestreview-2885846288
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A change as big as this must be done with a script that is 1:1 reproducible.

If the entire PR is partly scripted, partly manual, then those must be separate commits. Thus, the reviewer could manually check the manual changes and automatically reproduce the other part.

However, the automatically created part needs to be rather simple and not do anything bad - aka it should not need to be "fixed" by the manual part. Otherwise, you'd again need to go through the whole automatically created part to check whether everything was fixed...
