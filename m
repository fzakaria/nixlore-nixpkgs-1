From: "ayyess" <ayyess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Support spaces in substitute wrapper replacements
Date: Sun, 17 Dec 2023 13:17:20 +0000
Message-ID: <274719.c1859170369@nixpkgs.nixlore.dev>
In-Reply-To: <274719@nixpkgs.nixlore.dev>
References: <274719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274719#issuecomment-1859170369
X-GitHub-Login: ayyess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think `pkgs/build-support/substitute/substitute-all.sh` will still fail for filenames containing spaces due to unquoted variables but changing that file caused llvm to rebuild, and I don't know how many more, so I am not sure if it is worth fixing a 12 year old file that hasn't any raised issues.

I've now seen `__structuredAttrs` which may be a better approach than `toShellVars` so happy for any advice.
