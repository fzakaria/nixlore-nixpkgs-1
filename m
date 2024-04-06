From: "fin444" <fin444@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] apvlv: 0.1.5 -> 0.5.0
Date: Sat, 06 Apr 2024 21:48:10 +0000
Message-ID: <299239.rc1554718831@nixpkgs.nixlore.dev>
In-Reply-To: <299239.patch.bc2e4a537e01@nixpkgs.nixlore.dev>
References: <299239@nixpkgs.nixlore.dev> <299239.patch.bc2e4a537e01@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299239#discussion_r1554718831
X-GitHub-Login: fin444
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ap/apvlv/package.nix b/pkgs/by-name/ap/apvlv/package.nix
> @@ -0,0 +1,111 @@
> [...]
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "apvlv";
> +  version = "0.5.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "naihe2010";
> +    repo = "apvlv";
> +    rev = "refs/tags/v0.5.0-final";

This looks like a one-off version name so I think it's alright to hard-code, but should put a note on `version` stating `rev` will need to be manually updated to update the package in the future.
