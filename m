From: "douzebis" <douzebis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] base91: init at 0.1.0
Date: Wed, 21 May 2025 19:19:01 +0000
Message-ID: <409224.rc2101000822@nixpkgs.nixlore.dev>
In-Reply-To: <409224.rc2100862363@nixpkgs.nixlore.dev>
References: <409224@nixpkgs.nixlore.dev> <409224.rc2100862363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409224#discussion_r2101000822
X-GitHub-Login: douzebis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ba/base91/package.nix b/pkgs/by-name/ba/base91/package.nix
> @@ -0,0 +1,36 @@
> [...]
> +stdenv.mkDerivation rec {
> +  pname = "base91";
> +  version = "0.1.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "douzebis";
> +    repo = "base91";
> +    rev = "dcb6f9dd49b0c5e0e5640b341d495cb914d35877";

Done. (v0.1.0)
