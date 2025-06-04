From: "s0me1newithhand7s" <s0me1newithhand7s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cpc: init at 3.0.0
Date: Wed, 04 Jun 2025 21:34:52 +0000
Message-ID: <414056.rc2127479101@nixpkgs.nixlore.dev>
In-Reply-To: <414056.rc2127477892@nixpkgs.nixlore.dev>
References: <414056@nixpkgs.nixlore.dev> <414056.rc2127477892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414056#discussion_r2127479101
X-GitHub-Login: s0me1newithhand7s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cp/cpc/package.nix b/pkgs/by-name/cp/cpc/package.nix
> @@ -0,0 +1,29 @@
> [...]
> +rustPlatform.buildRustPackage rec {
> +  pname = "cpc";
> +  version = "v3.0.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "probablykasper";
> +    repo = "cpc";
> +    tag = version;

mkay
