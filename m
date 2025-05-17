From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgs/top-level/stage.nix: move most nixpkgs sets to variants
Date: Sat, 17 May 2025 18:18:23 +0000
Message-ID: <400351.c2888523592@nixpkgs.nixlore.dev>
In-Reply-To: <400351@nixpkgs.nixlore.dev>
References: <400351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400351#issuecomment-2888523592
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> My point here was that some people, like myself, want to evaluate and build variants. However, if it's in aliases then we'd get a bunch of eval errors due to throw. Separating it with a config option makes it possible to separate what can be built from what shouldn't be touched in a CI.

If you're setting up a whole CI, I think it shouldn't be too much of a hassle to pass arguments to Nixpkgs rather than going through a shorthand like we have here.
