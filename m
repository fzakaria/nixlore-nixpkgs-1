From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] aptakube: init at 1.11.10
Date: Thu, 26 Jun 2025 11:25:06 +0000
Message-ID: <407913.rc2168838298@nixpkgs.nixlore.dev>
In-Reply-To: <407913.patch.d9797a40c8f6@nixpkgs.nixlore.dev>
References: <407913@nixpkgs.nixlore.dev> <407913.patch.d9797a40c8f6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407913#discussion_r2168838298
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ap/aptakube/package.nix b/pkgs/by-name/ap/aptakube/package.nix
> @@ -0,0 +1,34 @@
> [...]
> +let
> +  pname = "aptakube";
> +  version = "1.11.8";
> +  meta = {
> +    homepage = "https://aptakube.com/";
> +    description = "Modern, lightweight and multi-cluster Kubernetes GUI";
> +    license = lib.licenses.unfree;
> +    maintainers = [ lib.maintainers.juliamertz ];

Please flip the order of commits - when you use your maintainer entry here, it had not been added to the maintainer list, yet.
