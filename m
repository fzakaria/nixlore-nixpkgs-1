From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] treewide: load structured attributes in all bash builders consistently
Date: Mon, 09 Dec 2024 17:40:26 +0000
Message-ID: <357053.c2528858736@nixpkgs.nixlore.dev>
In-Reply-To: <357053@nixpkgs.nixlore.dev>
References: <357053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357053#issuecomment-2528858736
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> [1] Well, glibc-locales ffom the stdenv bootstrap fails with

Yes, I know about this one, too.

I have it fixed locally, it's one of the many "move to env" in #263773. This will be the next step, after doing this PR and #237216. I haven't made up a good plan on how to identify those "move to env" cases on a bigger scale, though.
