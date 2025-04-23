From: "mattfield" <mattfield@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fluxcd-operator: init at 0.19.0
Date: Wed, 23 Apr 2025 20:55:01 +0000
Message-ID: <401176.rc2056859898@nixpkgs.nixlore.dev>
In-Reply-To: <401176.rc2056832541@nixpkgs.nixlore.dev>
References: <401176@nixpkgs.nixlore.dev> <401176.rc2056832541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401176#discussion_r2056859898
X-GitHub-Login: mattfield
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fl/fluxcd-operator/package.nix b/pkgs/by-name/fl/fluxcd-operator/package.nix
> @@ -0,0 +1,66 @@
> [...]
> +buildGo124Module (finalAttrs: {
> +  pname = "fluxcd-operator";
> +  version = "0.19.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "controlplaneio-fluxcd";
> +    repo = "fluxcd-operator";
> +    rev = "v${finalAttrs.version}";

Ah thank you, very good point. Updated 👍🏻
