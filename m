From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] omada-software-controller: init at 6.3.0.45
Date: Sun, 23 Nov 2025 20:04:10 +0000
Message-ID: <345652.rc2554292689@nixpkgs.nixlore.dev>
In-Reply-To: <345652.patch.fd8063113788@nixpkgs.nixlore.dev>
References: <345652@nixpkgs.nixlore.dev> <345652.patch.fd8063113788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345652#discussion_r2554292689
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/omada.nix b/nixos/tests/omada.nix
> @@ -0,0 +1,34 @@
> [...]
> +{
> +  name = "omada";
> +  meta.maintainers = with lib.maintainers; [ pathob ];
> +
> +  nodes.machine =
> +    {
> +      ...
> +    }:

This can be ommited.
