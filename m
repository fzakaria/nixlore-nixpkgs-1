From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] .github/workflows/nix-parse-v2: also check parseability with Nix 2.3
Date: Mon, 14 Apr 2025 07:37:45 +0000
Message-ID: <398122.c2800742360@nixpkgs.nixlore.dev>
In-Reply-To: <398122@nixpkgs.nixlore.dev>
References: <398122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398122#issuecomment-2800742360
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Feels a bit uneasy to have a Nix version that not longer receives security updates running in

Agreed.

We could maybe rewrite the job in a way that uses latest nix on the outside, and then runs nix 2.3 in the nix sandbox itself. This would also be a tiny step towards a future, where I could just do something like `nix-build ci` locally and have all the checks run there.
