From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pgraphs: 0.6.13 -> 0.6.17
Date: Thu, 22 Aug 2024 11:58:40 +0000
Message-ID: <333191.rc1726919643@nixpkgs.nixlore.dev>
In-Reply-To: <333191.patch.2a2d3cb4abb8@nixpkgs.nixlore.dev>
References: <333191@nixpkgs.nixlore.dev> <333191.patch.2a2d3cb4abb8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333191#discussion_r1726919643
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pg/pgraphs/package.nix b/pkgs/by-name/pg/pgraphs/package.nix
> @@ -6,16 +6,16 @@
> [...]
> +  version = "0.6.17";
>  
>    src = fetchFromGitHub {
>      owner = "pg-format";
>      repo = "pgraphs";
> -    rev = "refs/tags/v${version}";
> -    hash = "sha256-NLQMBEN/wO/xOMy+gX3sQZRqU8gYesXS7hwRGWyjvX0=";
> +    rev = "v${version}";

No, we want to keep refs/tags as that makes the reference unique across tags and branches.
