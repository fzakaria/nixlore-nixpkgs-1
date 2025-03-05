From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] testers.shfmt: init
Date: Wed, 05 Mar 2025 20:49:35 +0000
Message-ID: <385939.rc1982166365@nixpkgs.nixlore.dev>
In-Reply-To: <385939.rc1981285201@nixpkgs.nixlore.dev>
References: <385939@nixpkgs.nixlore.dev> <385939.rc1981285201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385939#discussion_r1982166365
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/testers/shfmt/default.nix b/pkgs/build-support/testers/shfmt/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +  name,
> +  src,
> +  indent ? 2,
> +}:
> +stdenvNoCC.mkDerivation (finalAttrs: {
> +  __structuredAttrs = true;
> +  strictDeps = true;
> +  inherit name src indent;

Ah, I had misunderstood what you meant in https://github.com/NixOS/nixpkgs/pull/385940#discussion_r1978801329, taking it to mean the user should always add the prefix manually. Sorry about that! Fixed in the latest.
