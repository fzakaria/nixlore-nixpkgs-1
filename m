From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nginx: link related packages in cfg.package
Date: Mon, 31 Mar 2025 08:07:02 +0000
Message-ID: <378070.rc2020575829@nixpkgs.nixlore.dev>
In-Reply-To: <378070.rc1938347496@nixpkgs.nixlore.dev>
References: <378070@nixpkgs.nixlore.dev> <378070.rc1938347496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378070#discussion_r2020575829
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/nginx/default.nix b/nixos/modules/services/web-servers/nginx/default.nix
> @@ -655,6 +655,16 @@ in
> [...]
>          '';
> +        relatedPackages = [
> +          "angie"
> +          "angieQuic"
> +          "nginxStable"
> +          "nginxMainline"
> +          "nginxQuic"
> +          "nginxShibboleth"

@SuperSandro2000 do you still block this?
