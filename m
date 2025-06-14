From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Workflow "Label PR" fails for old PRs ("Artifact has expired")
Date: Sat, 14 Jun 2025 17:27:40 +0000
Message-ID: <416719.c2972896146@nixpkgs.nixlore.dev>
In-Reply-To: <416719@nixpkgs.nixlore.dev>
References: <416719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/416719#issuecomment-2972896146
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One nice property this pre-created-map has: It would be much easier to debug / improve on locally. Because you'd just run a nix-expression and get the map as output - which you can then study to see which files are mapped to which owners.

We have quite a few issues / questions to improve which maintainers are pinged and those are really annoying to work on right now.
