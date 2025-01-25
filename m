From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] treewide: replace substituteAll with replaceVars (the end)
Date: Sat, 25 Jan 2025 21:00:49 +0000
Message-ID: <376800.c2614098361@nixpkgs.nixlore.dev>
In-Reply-To: <376800@nixpkgs.nixlore.dev>
References: <376800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376800#issuecomment-2614098361
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Right.. so I already have merge conflicts from the start. That's because I started on a merge-base between master and staging, not the latest staging. This is because there is still a tiny bit of build time involved to review this: Bootstrapping stdenv will have to happen, so that `replaceVars` can actually run.

Will probably only rebase, when the first review is through and the approach is approved in principle.
