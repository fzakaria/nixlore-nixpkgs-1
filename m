From: "nukdokplex" <nukdokplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] age-plugin-openpgp-card: init at 0.1.1
Date: Wed, 13 Aug 2025 13:59:40 +0000
Message-ID: <417923.rc2273575464@nixpkgs.nixlore.dev>
In-Reply-To: <417923.rc2271547578@nixpkgs.nixlore.dev>
References: <417923@nixpkgs.nixlore.dev> <417923.rc2271547578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417923#discussion_r2273575464
X-GitHub-Login: nukdokplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ag/age-plugin-openpgp-card/package.nix b/pkgs/by-name/ag/age-plugin-openpgp-card/package.nix
> @@ -0,0 +1,43 @@
> [...]
> +}:
> +rustPlatform.buildRustPackage (final: {
> +  pname = "age-plugin-openpgp-card";
> +  version = "0.1.1";
> +
> +  src = fetchFromGitHub {
> +    owner = "wiktor-k";
> +    repo = final.pname;

agreed
