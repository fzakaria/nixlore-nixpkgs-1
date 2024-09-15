From: "Faeranne" <Faeranne@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Potentially deprecate or change source for Duckstation due to License Change
Date: Sun, 15 Sep 2024 08:59:15 +0000
Message-ID: <341915.c2351479359@nixpkgs.nixlore.dev>
In-Reply-To: <341915@nixpkgs.nixlore.dev>
References: <341915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/341915#issuecomment-2351479359
X-GitHub-Login: Faeranne
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Would #336021 be affected by this?

Entirely depends on if the author argues that the scripting step qualifies as "packaging".  If so, then probably.  Either way it boils down to if it makes sense to find an alternative, deal with this as it approaches, or simply move on.

EDIT: Should probably add that *probably* it won't, since that pr is based on a version prior to the license change, but it would throw updates into doubt.
