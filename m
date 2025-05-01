From: "FKouhai" <FKouhai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wcc: 0.0.7-unstable-2025-01-13 -> 0.0.7-unstable-2025-04-30
Date: Thu, 01 May 2025 18:37:25 +0000
Message-ID: <403181.rc2070638146@nixpkgs.nixlore.dev>
In-Reply-To: <403181.patch.9f23f493b705@nixpkgs.nixlore.dev>
References: <403181@nixpkgs.nixlore.dev> <403181.patch.9f23f493b705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403181#discussion_r2070638146
X-GitHub-Login: FKouhai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wc/wcc/package.nix b/pkgs/by-name/wc/wcc/package.nix
> @@ -10,14 +10,15 @@
> [...]
>  
>    src = fetchFromGitHub {
>      owner = "endrazine";
>      repo = "wcc";
> -    rev = "fe1f71d7f6c756e196b82a884dc38bb8f8aef4d3";
> -    sha256 = "sha256-Kb9QIL+W0JFdfweqZL05OajXGGqXn6e6Jv3IVCr3BwQ=";
> +    rev = "8cbb49345d9596dfd37bd1b681753aacaab96475";
> +    sha256 = "sha256-JH03V1cW967yGhapk8A6iWttHHB8TKUN9hPAMP+n5bY=";

nit:
should be `hash` instead of `sha256`
