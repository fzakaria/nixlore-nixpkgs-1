From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgs/top-level/stage.nix: move most nixpkgs sets to variants
Date: Mon, 19 May 2025 15:32:20 +0000
Message-ID: <400351.c2891461341@nixpkgs.nixlore.dev>
In-Reply-To: <400351@nixpkgs.nixlore.dev>
References: <400351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400351#issuecomment-2891461341
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am still a bit confused, because I hate variants but like this PR.

If we want to provide short-hands, that can still be in the hydra jobset, but a new attribute set. Likewise for the CLI. Perhaps making those new entry points is sort of the stuff that @wolfgangwalther is already planning.

I don't really worry about drift in the meaning of "aliases" as that also seems like something we can clear up after the fact?
