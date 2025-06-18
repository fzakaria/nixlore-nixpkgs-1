From: "keenanweaver" <keenanweaver@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nero-umu: init at 1.1.1
Date: Wed, 18 Jun 2025 11:27:11 +0000
Message-ID: <417756.rc2154358429@nixpkgs.nixlore.dev>
In-Reply-To: <417756.rc2154348429@nixpkgs.nixlore.dev>
References: <417756@nixpkgs.nixlore.dev> <417756.rc2154348429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417756#discussion_r2154358429
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ne/nero-umu/package.nix b/pkgs/by-name/ne/nero-umu/package.nix
> @@ -0,0 +1,96 @@
> [...]
> +  version = "v1.1.1";
> +
> +  src = fetchFromGitHub {
> +    owner = "SeongGino";
> +    repo = "Nero-umu";
> +    tag = "${version}";
> +    hash = "sha256-sX/Z/b5stauut8qg6IV/DdsCIkdx1N3+y1jwoXHr1LY=";
> +  };

`version` needs to start with a number, plus `finalAttrs` modernization.
