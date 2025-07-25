From: "robinheghan" <robinheghan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gren: 0.4.5 -> 0.6.1
Date: Fri, 25 Jul 2025 18:59:52 +0000
Message-ID: <401729.c3120001991@nixpkgs.nixlore.dev>
In-Reply-To: <401729@nixpkgs.nixlore.dev>
References: <401729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401729#issuecomment-3120001991
X-GitHub-Login: robinheghan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It uses buildNpmPackage to not have to generate node_modules inside of the nixpkgs tree (which is not allowed).

The frontend doesn't have any dependencies, and can run without `node_modules`. There should be no reason to use `buildNpmPackage`.

> Could you tell me how the versioning / tagging scheme works for gren? There's blob-{version} and there's ${version}.
Which one should we be using?

`{version}` is the frontend
`blob-{version}` is the backend

The other changes looks like good improvements :)
