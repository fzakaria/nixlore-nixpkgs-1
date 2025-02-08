From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] treewide: replace substituteAll with replaceVars (the end)
Date: Sat, 08 Feb 2025 15:11:14 +0000
Message-ID: <376800.c2645774249@nixpkgs.nixlore.dev>
In-Reply-To: <376800@nixpkgs.nixlore.dev>
References: <376800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376800#issuecomment-2645774249
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, `substitute --replace-fail` and `replaceVars` are now fixed for this case. `build-replace-vars` gave me another 8 packages, which I had to fix for that after switching to replaceVars. I left those as fixup for now, for you to see @philiptaron.

`tests.replaceVars` is still building, it needs quite some stuff. This probably also makes the whole PR not really feasible to build through anymore.
