From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.extruct: 0.16.0 -> 0.17.0
Date: Mon, 22 Jul 2024 14:50:22 +0000
Message-ID: <327291.c2243153835@nixpkgs.nixlore.dev>
In-Reply-To: <327291@nixpkgs.nixlore.dev>
References: <327291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327291#issuecomment-2243153835
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@litchipi I think we can merge the PR, I assume @eclairevoyant was just pointing out that running NixOS tests for `mealie` and `tandoor-recipes` wouldn't actually show whether bump `python-extruct` broke anything, as they were already broken for different reasons.

EDIT: as for pinning to `python311` in `mealie`, you can open a new PR (and assign me as a reviewer) for that if you want.
