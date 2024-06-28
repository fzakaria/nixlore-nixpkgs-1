From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: hedgedoc (when patched in patchPhase)
Date: Fri, 28 Jun 2024 17:26:28 +0000
Message-ID: <319853.c2197366416@nixpkgs.nixlore.dev>
In-Reply-To: <319853@nixpkgs.nixlore.dev>
References: <319853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/319853#issuecomment-2197366416
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On the same nixpkgs rev, the only possibilities I can think of are either the derivation involved in the error wasn't reproducible, or sure, store corruption. Nix version should not matter here.

Give that yarn is involved, nonreproducibility would barely surprise me
