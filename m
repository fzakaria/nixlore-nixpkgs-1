From: "nevivurn" <nevivurn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tanka: 0.27.1 -> 0.28.0
Date: Thu, 12 Sep 2024 11:38:04 +0000
Message-ID: <340060.rc1756687393@nixpkgs.nixlore.dev>
In-Reply-To: <340060.patch.c779b2e7d265@nixpkgs.nixlore.dev>
References: <340060@nixpkgs.nixlore.dev> <340060.patch.c779b2e7d265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340060#discussion_r1756687393
X-GitHub-Login: nevivurn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/tanka/default.nix b/pkgs/applications/networking/cluster/tanka/default.nix
> @@ -14,6 +14,7 @@ buildGoModule rec {
>    vendorHash = "sha256-u2l3cX8PKHUCPkHuCOyED2LLWygYCDJEhfTjycEBzHI=";
>  
>    doCheck = false;
> +  env.GOWORK = "off";

We should also add a short comment as to why we're disabling gowork.
