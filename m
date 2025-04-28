From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pulsarctl: 4.1.0-SNAPSHOT -> 4.0.4.3
Date: Mon, 28 Apr 2025 18:19:39 +0000
Message-ID: <386353.rc2064246187@nixpkgs.nixlore.dev>
In-Reply-To: <386353.rc1997580617@nixpkgs.nixlore.dev>
References: <386353@nixpkgs.nixlore.dev> <386353.rc1997580617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386353#discussion_r2064246187
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pu/pulsarctl/package.nix b/pkgs/by-name/pu/pulsarctl/package.nix
> @@ -11,13 +11,13 @@
>  
>  buildGoModule rec {
>    pname = "pulsarctl";
> -  version = "4.1.0-SNAPSHOT";
> +  version = "4.0.1.5";

might not be a downgrade after all (anymore?)
