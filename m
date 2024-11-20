From: "steeleduncan" <steeleduncan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] factorio_achievement_enabler_linux: init at 1.3
Date: Wed, 20 Nov 2024 13:50:14 +0000
Message-ID: <357431.rc1850352525@nixpkgs.nixlore.dev>
In-Reply-To: <357431.r2448679264@nixpkgs.nixlore.dev>
References: <357431@nixpkgs.nixlore.dev> <357431.r2448679264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357431#discussion_r1850352525
X-GitHub-Login: steeleduncan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fa/factorio_achievement_enabler/default.nix b/pkgs/by-name/fa/factorio_achievement_enabler/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +stdenv.mkDerivation {
> +  pname = "FAE_Linux";
> +  version = "v0.2.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "UnlegitSenpaii";
> +    repo = "FAE_Linux";
> +    rev = "v1.3";

`refs/tags/v${version}` is slightly safer
