From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] podman-desktop: 1.13.2 -> 1.15.0
Date: Wed, 08 Jan 2025 06:31:52 +0000
Message-ID: <361460.rc1906545103@nixpkgs.nixlore.dev>
In-Reply-To: <361460.rc1896540669@nixpkgs.nixlore.dev>
References: <361460@nixpkgs.nixlore.dev> <361460.rc1896540669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361460#discussion_r1906545103
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/podman-desktop/default.nix b/pkgs/applications/virtualization/podman-desktop/default.nix
> @@ -3,30 +3,30 @@
> [...]
>    };
>  
> -  pnpmDeps = pnpm.fetchDeps {
> -    inherit (finalAttrs) pname version src;
> -    hash = "sha256-LPsNRd1c/cQeyBn3LZKnKeAsZ981sOkLYTnXIZL82LA=";
> +  pnpmDeps = pnpm_9.fetchDeps {
> +    inherit (finalAttrs) pname version src patches;
> +    hash = "sha256-EzkAcd84JEBq6eDkh9XCGfCyeo5r2vpZSIvb2hqpsBU=";

Might be related to https://github.com/NixOS/nixpkgs/pull/350063?
