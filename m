From: "nicoonoclaste" <nicoonoclaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add usrBinEnv setup hook for running scripts with `#!/usr/bin/env` shebang during build without patching them
Date: Thu, 08 Aug 2024 18:36:36 +0000
Message-ID: <319420.c2276431957@nixpkgs.nixlore.dev>
In-Reply-To: <319420@nixpkgs.nixlore.dev>
References: <319420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319420#issuecomment-2276431957
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Running nix-shell in a folder containing the following files seems to work fine for me

That [fails here][log], both with `nixpkgs-24.05` and a recent version of `nixpkgs-unstable`, with and without remote builds.
In any case, adding a test to the PR would make things less ambiguous, as it would ensure we are building the exact same thing, and show whether the test passes on @ofborg

[log]: https://gist.github.com/nbraud/b3d209a5d241284bb9fddb8e66584495
