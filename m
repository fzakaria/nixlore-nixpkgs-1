From: "jcaesar" <jcaesar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ispc: 1.26.0
Date: Fri, 07 Feb 2025 06:13:07 +0000
Message-ID: <379990.c2642032828@nixpkgs.nixlore.dev>
In-Reply-To: <379990@nixpkgs.nixlore.dev>
References: <379990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379990#issuecomment-2642032828
X-GitHub-Login: jcaesar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream says

> We typically don’t consider the creation of a release tag as a "public" release.

So the nitpickers correct action would be to not merge this but revert the version bump. Meanwhile, the tag got moved again. T_T

(One can get around the build failure with `nix build --impure --expr '(builtins.getFlake "nixpkgs").legacyPackages.${builtins.currentSystem}.fetchFromGitHub { sha256 = "sha256-PjETaRBrg3d86y6fguePTovq+3GaYw6eLqcY59+vIr8="; owner = "ispc"; repo = "ispc"; rev = "edb4ac7363aa12761057227af4ea2a912bc54866"; }'`)
