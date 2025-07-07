From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: Add CPE fields to meta
Date: Mon, 07 Jul 2025 15:04:51 +0000
Message-ID: <409797.c3045550396@nixpkgs.nixlore.dev>
In-Reply-To: <409797@nixpkgs.nixlore.dev>
References: <409797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409797#issuecomment-3045550396
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think we could have both `cpe` and `potentialCPEs` output fields, with the first filled out if maintainer researched the specific way that vendor uses, and the second filled out if there is no such information with all guesses for CPEs that we have.

Wouldn't this require us to modify every package and confirm that every guess is correct?

We did something similar with meta.mainProgram defaulting to pname which then printed a warning but I think that overall worked very well.
