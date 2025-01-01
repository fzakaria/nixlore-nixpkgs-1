From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sview: init at 20_08
Date: Wed, 01 Jan 2025 17:50:51 +0000
Message-ID: <344922.rc1900438296@nixpkgs.nixlore.dev>
In-Reply-To: <344922.rc1885749962@nixpkgs.nixlore.dev>
References: <344922@nixpkgs.nixlore.dev> <344922.rc1885749962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344922#discussion_r1900438296
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sv/sview/package.nix b/pkgs/by-name/sv/sview/package.nix
> @@ -0,0 +1,84 @@
> [...]
> +stdenv.mkDerivation rec {
> +  pname = "sview";
> +  version = "20_08";
> +
> +  src = fetchFromGitHub {
> +    owner = "gkv311";
> +    repo = "sview";
> +    rev = version;

Yes, `tag` is new, see #355973.
