From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresqlPackages.sqlite_fdw: 2.4.0 -> 2.5.0
Date: Thu, 12 Dec 2024 17:48:29 +0000
Message-ID: <364337.c2539614774@nixpkgs.nixlore.dev>
In-Reply-To: <364337@nixpkgs.nixlore.dev>
References: <364337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364337#issuecomment-2539614774
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Ah, this extension itself wasn't even backported to 24.11, so no need to update it there.
