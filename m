From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Replacing ofBorg with GitHub Actions
Date: Sun, 15 Dec 2024 15:26:30 +0000
Message-ID: <355847.c2543915995@nixpkgs.nixlore.dev>
In-Reply-To: <355847@nixpkgs.nixlore.dev>
References: <355847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/355847#issuecomment-2543915995
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

GA eval runs out of memory in #303849:
https://github.com/NixOS/nixpkgs/actions/runs/12339733507/job/34436410147?pr=303849

It runs through locally with `nix-build ci -A eval.full ...`.

Is this another example of https://github.com/NixOS/nixpkgs/issues/355847#issuecomment-2489906776, so reducing the chunkSize would help?
