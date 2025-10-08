From: "jopejoe1" <jopejoe1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ocamlPackages: fix eval and let ci check that it still evals
Date: Wed, 08 Oct 2025 19:20:29 +0000
Message-ID: <406555.c3382894050@nixpkgs.nixlore.dev>
In-Reply-To: <406555@nixpkgs.nixlore.dev>
References: <406555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406555#issuecomment-3382894050
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I would love to merge this for 25.11. Other than the merge conflicts and the CI failures, anything else that remains as a TODO?

There is this comment from @wolfgangwalther:
> I'm not sure about the big swap of throw -> broken, yet. It would be great if there was something like a mkOcamPackge instead of mkDerivation everywhere, and if that logic was in a single place, not spread in every file. This would make it easier to migrate to a different pattern later / iterate on the exact solution.

But I'm not sure if I have the time currently to implement that.
