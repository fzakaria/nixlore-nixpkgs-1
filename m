From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/input-method: deprecate .enabled option; add .type and .enable options
Date: Sun, 12 May 2024 08:43:57 +0000
Message-ID: <310708.c2106169427@nixpkgs.nixlore.dev>
In-Reply-To: <310708@nixpkgs.nixlore.dev>
References: <310708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310708#issuecomment-2106169427
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, if we're not breaking anything, I believe it could even be backported per https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#changes-acceptable-for-releases:
> The release branches should generally only receive backwards-compatible changes, both for the Nix expressions and derivations.
