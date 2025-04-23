From: "Guelakais" <Guelakais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gz-cmake: init at 4.1.1
Date: Wed, 23 Apr 2025 09:48:22 +0000
Message-ID: <400606.rc2055682702@nixpkgs.nixlore.dev>
In-Reply-To: <400606.rc2055658079@nixpkgs.nixlore.dev>
References: <400606@nixpkgs.nixlore.dev> <400606.rc2055658079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400606#discussion_r2055682702
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gz/gz-cmake/package.nix b/pkgs/by-name/gz/gz-cmake/package.nix
> @@ -0,0 +1,48 @@
> [...]
> +in
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "gz-cmake";
> +  version = version;
> +  src = fetchFromGitHub {
> +    owner = "gazebosim";
> +    repo = "gz-cmake";
> +    tag = "gz-cmake${tag_version}";

again?
