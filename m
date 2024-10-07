From: "imincik" <imincik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pyproj: change data dir priorities
Date: Mon, 07 Oct 2024 08:03:48 +0000
Message-ID: <282139.c2396203362@nixpkgs.nixlore.dev>
In-Reply-To: <282139@nixpkgs.nixlore.dev>
References: <282139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282139#issuecomment-2396203362
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> In this case, I think we should probably package proj-data, because we don't currently (or I didn't find it), and that's a shame. Then, this derivation would be an arg to proj derivation, probably behind a `withProjData` flag.

proj-data PR is here - https://github.com/NixOS/nixpkgs/pull/290643 .
