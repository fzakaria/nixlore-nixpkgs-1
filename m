From: "MatthewCroughan" <MatthewCroughan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fluxengine: init at unstable-2025-04-14
Date: Tue, 15 Jul 2025 12:20:07 +0000
Message-ID: <425174.rc2207328746@nixpkgs.nixlore.dev>
In-Reply-To: <425174.rc2206599661@nixpkgs.nixlore.dev>
References: <425174@nixpkgs.nixlore.dev> <425174.rc2206599661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425174#discussion_r2207328746
X-GitHub-Login: MatthewCroughan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fl/fluxengine/package.nix b/pkgs/by-name/fl/fluxengine/package.nix
> @@ -0,0 +1,54 @@
> [...]
> +stdenv.mkDerivation rec {
> +  pname = "fluxengine";
> +  version = "unstable-2025-04-14";
> +
> +  src = fetchFromGitHub {
> +    owner = "davidgiven";
> +    repo = "fluxengine";
> +    rev = version;

Tags like what @acid-bong ? I don't understand
