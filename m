From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] kubectl-sniff:init at 1.6.2
Date: Thu, 03 Jul 2025 20:12:05 +0000
Message-ID: <331587.rc2183674604@nixpkgs.nixlore.dev>
In-Reply-To: <331587.patch.3f817ed40380@nixpkgs.nixlore.dev>
References: <331587@nixpkgs.nixlore.dev> <331587.patch.3f817ed40380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331587#discussion_r2183674604
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/ksniff/default.nix b/pkgs/applications/networking/cluster/ksniff/default.nix
> @@ -0,0 +1,51 @@
> [...]
> +
> +  meta = {
> +    description = "Kubernetes CLI plugin for live capture of network traffic between pods";
> +    homepage = "https://github.com/eldadru/ksniff";
> +    license = lib.licenses.mit;
> +    maintainers = with lib.maintainers; [ behoof4mind ];
> +    platforms = with lib.platforms; linux ++ darwin;
> +  };

Please add `meta.mainProgram`.
