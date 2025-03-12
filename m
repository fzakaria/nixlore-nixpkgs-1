From: "antonmosich" <antonmosich@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] chromaprint: add checks
Date: Wed, 12 Mar 2025 12:11:17 +0000
Message-ID: <389190.r2678089073@nixpkgs.nixlore.dev>
In-Reply-To: <389190@nixpkgs.nixlore.dev>
References: <389190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389190#pullrequestreview-2678089073
X-GitHub-Login: antonmosich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Diff LGTM, you _could_ use the moment where you're changing the file to touch up the derivation a little (replace `mkDerivation rec` with the [`finalAttrs` pattern](https://nixos.org/manual/nixpkgs/unstable/#mkderivation-recursive-attributes), remove the [`with lib;` antipattern](https://github.com/nixos/nixpkgs/issues/208242), and whatever else you spot)

Reviewed-by: antonmosich <antonmosich@users.noreply.github.com>
